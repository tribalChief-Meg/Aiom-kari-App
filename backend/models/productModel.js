import mongoose from "mongoose";

const { ObjectId } = mongoose.Schema;

// ✅ Review Schema for product reviews
const reviewSchema = new mongoose.Schema(
  {
    name: { type: String, required: true },
    rating: { type: Number, required: true },
    comment: { type: String, required: true },
    user: {
      type: ObjectId,
      required: true,
      ref: "User", // References User model
    },
  },
  { timestamps: true }
);

// ✅ Product Schema
const productSchema = new mongoose.Schema(
  {
    sellerId: { type: ObjectId, ref: "User", required: true }, // Seller reference
    name: { type: String, required: true }, // Product name
    images: [{ type: String, required: true }], // Array of image URLs
    brand: { type: String, required: true }, // Product brand
    quantity: { type: Number, required: true }, // Available quantity
    category: { type: ObjectId, ref: "Category", required: true }, // Category reference
    subcategory: { type: ObjectId, ref: "Subcategory" }, // Subcategory reference
    description: { type: String, required: true }, // Product description
    detail: { type: Map, of: String, required: true }, // Additional product details (e.g., material, size)

    // Reviews
    reviews: [reviewSchema],
    rating: { type: Number, required: true, default: 0 }, // Average rating
    numReviews: { type: Number, required: true, default: 0 }, // Number of reviews

    // Pricing
    actualPrice: { type: Number, required: true, default: 0 }, // Original price
    discountPercentage: { type: Number, required: true, default: 0 }, // Discount percentage
    countInStock: { type: Number, required: true, default: 0 }, // Stock count
  },
  { timestamps: true }
);

// ✅ Virtual Field for Discounted Price
productSchema.virtual("discountedPrice").get(function () {
  return this.actualPrice * (1 - this.discountPercentage / 100);
});

// ✅ Export Product Model
const Product = mongoose.model("Product", productSchema);
export default Product;
