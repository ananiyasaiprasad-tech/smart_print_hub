const express = require("express");
const cors = require("cors");
const { MongoClient, ObjectId } = require("mongodb");
const bcrypt = require("bcryptjs");
const jwt = require("jsonwebtoken");
require("dotenv").config();

const app = express();
const PORT = 5000;

// Middleware
app.use(cors());
app.use(express.json());

// MongoDB connection
const client = new MongoClient(process.env.MONGODB_URI, {
  family: 4,
});

let ordersCollection;
let shopsCollection;
let shopAccountsCollection;
let deliveryPartnersCollection;

// Connect to MongoDB
async function connectDatabase() {
  try {
    await client.connect();

    const database = client.db("SmartPrintHub");

    ordersCollection = database.collection("orders");
    shopsCollection = database.collection("shops");
    shopAccountsCollection = database.collection("shopAccounts");
    deliveryPartnersCollection = database.collection("deliveryPartners");
    const shopCount = await shopsCollection.countDocuments();

if (shopCount === 0) {
  await shopsCollection.insertMany([
    {
      name: "Quick Print Center",
      distance: 0.8,
      rating: 4.7,
      wait: 10,
      price: 25.0,
      available: true,
    },
    {
      name: "Sri Lakshmi Xerox",
      distance: 1.2,
      rating: 4.5,
      wait: 15,
      price: 30.0,
      available: true,
    },
    {
      name: "Campus Print Hub",
      distance: 1.5,
      rating: 4.8,
      wait: 8,
      price: 28.0,
      available: true,
    },
  ]);

  console.log("Default shops inserted successfully!");
}


// Add demo GPS coordinates to existing shops
// These are temporary testing locations, not actual shop addresses.

const demoShopLocations = [
  {
    name: "Quick Print Center",
    latitude: 13.0827,
    longitude: 80.2707,
  },
  {
    name: "Sri Lakshmi Xerox",
    latitude: 13.0850,
    longitude: 80.2730,
  },
  {
    name: "Campus Print Hub",
    latitude: 13.0800,
    longitude: 80.2680,
  },
];

for (const shop of demoShopLocations) {
  await shopsCollection.updateOne(
    {
      name: shop.name,
      latitude: { $exists: false },
    },
    {
      $set: {
        latitude: shop.latitude,
        longitude: shop.longitude,
        locationIsDemo: true,
      },
    }
  );
}

console.log("Demo shop locations added successfully!");

// Create default shop login accounts
const defaultAccounts = [
  {
    shopName: "Quick Print Center",
    username: process.env.QUICKPRINT_USERNAME,
    password: process.env.QUICKPRINT_PASSWORD,
  },
  {
    shopName: "Sri Lakshmi Xerox",
    username: process.env.SRILAKSHMI_USERNAME,
    password: process.env.SRILAKSHMI_PASSWORD,
  },
  {
    shopName: "Campus Print Hub",
    username: process.env.CAMPUSPRINT_USERNAME,
    password: process.env.CAMPUSPRINT_PASSWORD,
  },
];

for (const account of defaultAccounts) {
  if (!account.username || !account.password) {
    throw new Error("Shop login credentials are missing in .env");
  }

  const existingAccount = await shopAccountsCollection.findOne({
    username: account.username,
  });

  if (!existingAccount) {
    const hashedPassword = await bcrypt.hash(account.password, 10);

    await shopAccountsCollection.insertOne({
      shopName: account.shopName,
      username: account.username,
      password: hashedPassword,
      createdAt: new Date(),
    });

    console.log(`Shop account created: ${account.username}`);
  }
}

for (const account of defaultAccounts) {
  const existingAccount = await shopAccountsCollection.findOne({
    username: account.username,
  });

  if (!existingAccount) {
    const hashedPassword = await bcrypt.hash(account.password, 10);

    await shopAccountsCollection.insertOne({
      shopName: account.shopName,
      username: account.username,
      password: hashedPassword,
      createdAt: new Date(),
    });

    console.log(`Shop account created: ${account.username}`);
  }
}

// Create default delivery partner accounts
const defaultDeliveryPartners = [
  {
    name: "Delivery Partner 1",
    username: process.env.DELIVERY_PARTNER_1_USERNAME,
    password: process.env.DELIVERY_PARTNER_1_PASSWORD,
  },
  {
    name: "Delivery Partner 2",
    username: process.env.DELIVERY_PARTNER_2_USERNAME,
    password: process.env.DELIVERY_PARTNER_2_PASSWORD,
  },
  {
    name: "Delivery Partner 3",
    username: process.env.DELIVERY_PARTNER_3_USERNAME,
    password: process.env.DELIVERY_PARTNER_3_PASSWORD,
  },
];

for (const partner of defaultDeliveryPartners) {
  if (!partner.username || !partner.password) {
    throw new Error(
      "Delivery partner credentials are missing in .env"
    );
  }

  const existingPartner =
    await deliveryPartnersCollection.findOne({
      username: partner.username,
    });

  if (!existingPartner) {
    const hashedPassword = await bcrypt.hash(
      partner.password,
      10
    );

    await deliveryPartnersCollection.insertOne({
      name: partner.name,
      username: partner.username,
      password: hashedPassword,
      available: true,
      createdAt: new Date(),
    });

    console.log(
      `Delivery partner account created: ${partner.name}`
    );
  }
}

    console.log("MongoDB connected successfully!");
  } catch (error) {
    console.error("MongoDB connection error:", error);
    throw error;
  }
}

// Home route
app.get("/", (req, res) => {
  res.send("Smart Printhub Backend is Running!");
});

// Verify Shop Login Token
function verifyShopToken(req, res, next) {
  const authHeader = req.headers.authorization;

  if (!authHeader || !authHeader.startsWith("Bearer ")) {
    return res.status(401).json({
      message: "Authentication token required",
    });
  }

  const token = authHeader.split(" ")[1];

  try {
    const decoded = jwt.verify(
      token,
      process.env.JWT_SECRET
    );

    req.shop = decoded;
    next();
  } catch (error) {
    return res.status(401).json({
      message: "Invalid or expired token",
    });
  }
}

// Shop Login API
app.post("/api/shop-login", async (req, res) => {
  try {
    const { username, password } = req.body;

    if (!username || !password) {
      return res.status(400).json({
        message: "Username and password are required",
      });
    }

    const account = await shopAccountsCollection.findOne({
      username: username,
    });

    if (!account) {
      return res.status(401).json({
        message: "Invalid username or password",
      });
    }

    const passwordMatches = await bcrypt.compare(
      password,
      account.password
    );

    if (!passwordMatches) {
      return res.status(401).json({
        message: "Invalid username or password",
      });
    }

    if (!process.env.JWT_SECRET) {
      return res.status(500).json({
        message: "JWT_SECRET is not configured",
      });
    }

    const token = jwt.sign(
      {
        shopName: account.shopName,
        username: account.username,
      },
      process.env.JWT_SECRET,
      { expiresIn: "8h" }
    );

    res.status(200).json({
      message: "Login successful",
      token: token,
      shopName: account.shopName,
    });
  } catch (error) {
    console.error("Shop login error:", error);

    res.status(500).json({
      message: "Shop login failed",
    });
  }
});


// Delivery Partner Login API
app.post("/api/delivery-partner-login", async (req, res) => {
  try {
    const { username, password } = req.body;

    if (!username || !password) {
      return res.status(400).json({
        message: "Username and password are required",
      });
    }

    const partner = await deliveryPartnersCollection.findOne({
      username: username,
    });

    if (!partner) {
      return res.status(401).json({
        message: "Invalid username or password",
      });
    }

    const passwordMatches = await bcrypt.compare(
      password,
      partner.password
    );

    if (!passwordMatches) {
      return res.status(401).json({
        message: "Invalid username or password",
      });
    }

    if (!process.env.JWT_SECRET) {
      return res.status(500).json({
        message: "JWT_SECRET is not configured",
      });
    }

    const token = jwt.sign(
      {
        partnerId: partner._id.toString(),
        partnerName: partner.name,
        username: partner.username,
        role: "deliveryPartner",
      },
      process.env.JWT_SECRET,
      { expiresIn: "8h" }
    );

    res.status(200).json({
      message: "Delivery partner login successful",
      token: token,
      partnerName: partner.name,
    });

  } catch (error) {
    console.error("Delivery partner login error:", error);

    res.status(500).json({
      message: "Delivery partner login failed",
    });
  }
});

// Verify Delivery Partner Token
function verifyDeliveryPartnerToken(req, res, next) {
  const authHeader = req.headers.authorization;

  if (!authHeader || !authHeader.startsWith("Bearer ")) {
    return res.status(401).json({
      message: "Authentication token required",
    });
  }

  const token = authHeader.split(" ")[1];

  try {
    const decoded = jwt.verify(
      token,
      process.env.JWT_SECRET
    );

    if (decoded.role !== "deliveryPartner") {
      return res.status(403).json({
        message: "Access denied",
      });
    }

    req.deliveryPartner = decoded;
    next();
  } catch (error) {
    return res.status(401).json({
      message: "Invalid or expired token",
    });
  }
}


// Get Delivery Partner Requests
app.get(
  "/api/delivery-partner/requests",
  verifyDeliveryPartnerToken,
  async (req, res) => {
    try {
      const partnerName = req.deliveryPartner.partnerName;

      const orders = await ordersCollection
        .find({
          deliveryOption: "Home Delivery",
          deliveryPartner: partnerName,
          deliveryStatus: {
  $in: ["Requested", "Accepted", "Handed Over", "Picked Up", "Delivered"],
},
        })
        .sort({ deliveryRequestedAt: -1 })
        .toArray();

      res.status(200).json(orders);
    } catch (error) {
      console.error("Delivery requests error:", error);

      res.status(500).json({
        message: "Failed to fetch delivery requests",
      });
    }
  }
);


// Accept Delivery Request
app.put(
  "/api/delivery-partner/accept/:id",
  verifyDeliveryPartnerToken,
  async (req, res) => {
    try {
      const { id } = req.params;
      const partnerName = req.deliveryPartner.partnerName;

      if (!ObjectId.isValid(id)) {
        return res.status(400).json({
          message: "Invalid order ID",
        });
      }

      const result = await ordersCollection.updateOne(
        {
          _id: new ObjectId(id),
          deliveryOption: "Home Delivery",
          deliveryPartner: partnerName,
          deliveryStatus: "Requested",
        },
        {
          $set: {
            deliveryStatus: "Accepted",
            deliveryAcceptedAt: new Date(),
          },
        }
      );

      if (result.matchedCount === 0) {
        return res.status(404).json({
          message: "Delivery request not found or already accepted",
        });
      }

      res.status(200).json({
        message: "Delivery accepted successfully",
      });

    } catch (error) {
      console.error("Accept delivery error:", error);

      res.status(500).json({
        message: "Failed to accept delivery",
      });
    }
  }
);


// Mark Delivery as Picked Up
app.put(
  "/api/delivery-partner/pickup/:id",
  verifyDeliveryPartnerToken,
  async (req, res) => {
    try {
      const { id } = req.params;
      const partnerName = req.deliveryPartner.partnerName;

      if (!ObjectId.isValid(id)) {
        return res.status(400).json({
          message: "Invalid order ID",
        });
      }

      const result = await ordersCollection.updateOne(
        {
          _id: new ObjectId(id),
          deliveryOption: "Home Delivery",
          deliveryPartner: partnerName,
          deliveryStatus: "Handed Over",
        },
        {
          $set: {
            deliveryStatus: "Picked Up",
            deliveryPickedUpAt: new Date(),
          },
        }
      );

      if (result.matchedCount === 0) {
        return res.status(404).json({
          message: "Order not found or not ready for pickup",
        });
      }

      res.status(200).json({
        message: "Documents picked up successfully",
      });
    } catch (error) {
      console.error("Pickup error:", error);

      res.status(500).json({
        message: "Failed to update pickup status",
      });
    }
  }
);


// Mark Delivery as Delivered
app.put(
  "/api/delivery-partner/deliver/:id",
  verifyDeliveryPartnerToken,
  async (req, res) => {
    try {
      const { id } = req.params;
      const partnerName = req.deliveryPartner.partnerName;

      if (!ObjectId.isValid(id)) {
        return res.status(400).json({
          message: "Invalid order ID",
        });
      }

      const result = await ordersCollection.updateOne(
        {
          _id: new ObjectId(id),
          deliveryOption: "Home Delivery",
          deliveryPartner: partnerName,
          deliveryStatus: "Picked Up",
        },
        {
          $set: {
            deliveryStatus: "Delivered",
            deliveryDeliveredAt: new Date(),
            status: "Completed",
            updatedAt: new Date(),
          },
        }
      );

      if (result.matchedCount === 0) {
        return res.status(404).json({
          message: "Order not found or not yet picked up",
        });
      }

      res.status(200).json({
        message: "Order delivered successfully",
      });
    } catch (error) {
      console.error("Delivery completion error:", error);

      res.status(500).json({
        message: "Failed to update delivery status",
      });
    }
  }
);


// Create Order API
app.post("/api/orders", async (req, res) => {
  try {
    const order = req.body;

    console.log("New Order Received:");
    console.log(order);

    const result = await ordersCollection.insertOne({
      fileName: order.fileName,
      shopName: order.shopName,
      amount: order.amount,
      paymentMethod: order.paymentMethod,
      deliveryOption: order.deliveryOption,
      status: order.status,
      

       // Emergency priority
  isEmergency: order.isEmergency === true,


      // Printing details
      copies: order.copies,
      colorMode: order.colorMode,
      printSide: order.printSide,
      paperSize: order.paperSize,
      pageRange: order.pageRange,

      createdAt: new Date(),
    });
    console.log("ORDER INSERTED SUCCESSFULLY!");
console.log("MongoDB Order ID:", result.insertedId);
console.log("Database: SmartPrintHub");
console.log("Collection: orders");

    res.status(201).json({
      message: "Order saved successfully",
      orderId: result.insertedId,
    });
  } catch (error) {
    console.error("Error saving order:", error);

    res.status(500).json({
      message: "Failed to save order",
    });
  }
});



// Shop hands over the printed documents to the delivery partner
app.put(
  "/api/shop/orders/:id/handover",
  verifyShopToken,
  async (req, res) => {
    try {
      const { id } = req.params;
      const shopName = req.shop.shopName;

      if (!ObjectId.isValid(id)) {
        return res.status(400).json({
          message: "Invalid order ID",
        });
      }

      const result = await ordersCollection.updateOne(
        {
          _id: new ObjectId(id),
          shopName: shopName,
          deliveryOption: "Home Delivery",
          status: "Ready for Pickup",
          deliveryStatus: "Accepted",
        },
        {
          $set: {
            deliveryStatus: "Handed Over",
            deliveryHandedOverAt: new Date(),
          },
        }
      );

      if (result.matchedCount === 0) {
        return res.status(404).json({
          message: "Order not found or not ready for handover",
        });
      }

      res.status(200).json({
        message: "Documents handed over to delivery partner successfully",
      });
    } catch (error) {
      console.error("Handover error:", error);

      res.status(500).json({
        message: "Failed to hand over documents",
      });
    }
  }
);


// Get All Orders API
app.get("/api/orders", async (req, res) => {
  try {
    const orders = await ordersCollection
      .find({})
      .sort({ createdAt: -1 })
      .toArray();

    res.status(200).json(orders);
  } catch (error) {
    console.error("Error fetching orders:", error);

    res.status(500).json({
      message: "Failed to fetch orders",
    });
  }
});


// Save Delivery Partner Request API
app.put("/api/orders/:id/delivery-request", async (req, res) => {
  try {
    const { id } = req.params;
    const { partnerName } = req.body;

    if (!ObjectId.isValid(id)) {
      return res.status(400).json({
        message: "Invalid order ID",
      });
    }

    if (!partnerName) {
      return res.status(400).json({
        message: "Delivery partner name is required",
      });
    }

    const result = await ordersCollection.updateOne(
      {
        _id: new ObjectId(id),
        deliveryOption: "Home Delivery",
      },
      {
        $set: {
          deliveryPartner: partnerName,
          deliveryStatus: "Requested",
          deliveryRequestedAt: new Date(),
        },
      }
    );

    if (result.matchedCount === 0) {
      return res.status(404).json({
        message: "Home delivery order not found",
      });
    }

    console.log("Delivery partner request saved!");
    console.log("Partner:", partnerName);
    console.log("Order ID:", id);

    res.status(200).json({
      message: "Delivery partner request saved successfully",
    });

  } catch (error) {
    console.error("Delivery request error:", error);

    res.status(500).json({
      message: "Failed to save delivery request",
    });
  }
});



/* Get Orders for the Logged-in Shop */
app.get("/api/shop/orders", verifyShopToken, async (req, res) => {
  try {
    const shopName = req.shop.shopName;

    const orders = await ordersCollection
      .find({ shopName: shopName })
      .sort({ isEmergency: -1, createdAt: -1 })
      .toArray();

    res.status(200).json(orders);
  } catch (error) {
    console.error("Error fetching shop orders:", error);

    res.status(500).json({
      message: "Failed to fetch shop orders",
    });
  }
});


// Update Order Status API

 // Secure Update Order Status API
app.put(
  "/api/orders/:id/status",
  verifyShopToken,
  async (req, res) => {
    try {
      const { id } = req.params;
      const { status } = req.body;
      const shopName = req.shop.shopName;

      const allowedStatuses = [
        "Confirmed",
        "Printing",
        "Ready for Pickup",
        "Completed",
      ];

      if (!ObjectId.isValid(id)) {
        return res.status(400).json({
          message: "Invalid order ID",
        });
      }

      if (!allowedStatuses.includes(status)) {
        return res.status(400).json({
          message: "Invalid order status",
        });
      }

      const result = await ordersCollection.updateOne(
        {
          _id: new ObjectId(id),
          shopName: shopName,
        },
        {
          $set: {
            status: status,
            updatedAt: new Date(),
          },
        }
      );

      if (result.matchedCount === 0) {
        return res.status(404).json({
          message: "Order not found for this shop",
        });
      }

      res.status(200).json({
        message: "Order status updated successfully",
      });
    } catch (error) {
      console.error("Error updating order status:", error);

      res.status(500).json({
        message: "Failed to update order status",
      });
    }
  }
);


// Get All Shops API
app.get("/api/shops", async (req, res) => {
  try {
    const shops = await shopsCollection.find({}).toArray();

    res.status(200).json(shops);
  } catch (error) {
    console.error("Error fetching shops:", error);

    res.status(500).json({
      message: "Failed to fetch shops",
    });
  }
});

// Queue Prediction API
app.get("/api/shops/:shopName/queue", async (req, res) => {
  try {
    const shopName = req.params.shopName;

    // Active orders in the shop queue
    const activeOrders = await ordersCollection
      .find({
        shopName: shopName,
        status: {
          $in: [
            "Confirmed",
            "Printing",
            "Ready for Pickup",
          ],
        },
      })
      .toArray();

    // Estimate 5 minutes for each active order
    const estimatedWaitTime =
      activeOrders.length * 5;

    res.status(200).json({
      shopName: shopName,
      queueLength: activeOrders.length,
      estimatedWaitTime: estimatedWaitTime,
    });
  } catch (error) {
    console.error("Error predicting queue:", error);

    res.status(500).json({
      message: "Failed to predict queue",
    });
  }
});

app.put(
  "/api/delivery-partner/location/:id",
  verifyDeliveryPartnerToken,
  async (req, res) => {
    try {
      const { latitude, longitude } = req.body;
      const orderId = req.params.id;
      const partnerName = req.deliveryPartner.partnerName;

      if (
        typeof latitude !== "number" ||
        typeof longitude !== "number"
      ) {
        return res.status(400).json({
          message: "Valid latitude and longitude are required",
        });
      }

      if (!ObjectId.isValid(orderId)) {
        return res.status(400).json({
          message: "Invalid order ID",
        });
      }

      const result = await ordersCollection.updateOne(
        {
          _id: new ObjectId(orderId),
          deliveryOption: "Home Delivery",
          deliveryPartner: partnerName,
          deliveryStatus: "Picked Up",
        },
        {
          $set: {
            deliveryLatitude: latitude,
            deliveryLongitude: longitude,
            deliveryLocationUpdatedAt: new Date(),
          },
        }
      );

      if (result.matchedCount === 0) {
        return res.status(404).json({
          message: "Active delivery order not found",
        });
      }

      res.json({
        message: "Delivery location updated successfully",
      });
    } catch (error) {
      console.error("Location update error:", error);
      res.status(500).json({
        message: "Failed to update delivery location",
      });
    }
  }
);

app.get("/api/orders/:id/delivery-location", async (req, res) => {
  try {
    if (!ObjectId.isValid(req.params.id)) {
      return res.status(400).json({
        message: "Invalid order ID",
      });
    }

    const order = await ordersCollection.findOne(
      { _id: new ObjectId(req.params.id) },
      {
        projection: {
          deliveryOption: 1,
          deliveryStatus: 1,
          deliveryLatitude: 1,
          deliveryLongitude: 1,
          deliveryLocationUpdatedAt: 1,
        },
      }
    );

    if (!order || order.deliveryOption !== "Home Delivery") {
      return res.status(404).json({
        message: "Delivery order not found",
      });
    }

    if (
      order.deliveryLatitude == null ||
      order.deliveryLongitude == null
    ) {
      return res.json({
        locationAvailable: false,
        message: "Waiting for delivery partner location",
      });
    }

    res.json({
      locationAvailable: true,
      latitude: order.deliveryLatitude,
      longitude: order.deliveryLongitude,
      deliveryStatus: order.deliveryStatus,
      updatedAt: order.deliveryLocationUpdatedAt,
    });
  } catch (error) {
    console.error("Get delivery location error:", error);
    res.status(500).json({
      message: "Failed to get delivery location",
    });
  }
});

// Start server after connecting to database
connectDatabase().then(() => {
  app.listen(PORT, () => {
    console.log(`Server running on port ${PORT}`);
  });
});
