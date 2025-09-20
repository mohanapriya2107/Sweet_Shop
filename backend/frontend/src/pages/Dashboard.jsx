import { useState, useEffect } from "react";
import { sweetsAPI } from "../api";
import "./dashboard.css";

export default function Dashboard({ currentUser }) {
  const [sweets, setSweets] = useState([]);
  const [message, setMessage] = useState("");
  const [search, setSearch] = useState({ name: "", category: "", min_price: "", max_price: "" });
  const [form, setForm] = useState({ name: "", category: "", price: "", quantity: "" });

  const fetchSweets = async () => {
    try {
      const res = await sweetsAPI.get("/");
      setSweets(res.data);
    } catch (err) {
      console.error("Failed to fetch sweets:", err);
      setSweets([]);
    }
  };

  useEffect(() => { fetchSweets(); }, []);

  const showMessage = (text, color = "green") => {
    setMessage({ text, color });
    setTimeout(() => setMessage(""), 3000);
  };

  const handlePurchase = async (id) => {
    try {
      await sweetsAPI.post(`/${id}/purchase`, { quantity: 1 });
      showMessage("Purchase successful!", "green");
      fetchSweets();
    } catch (err) {
      console.error(err);
      showMessage("Purchase failed!", "red");
    }
  };

  const handleSearchChange = (e) => setSearch({ ...search, [e.target.name]: e.target.value });
  const handleFormChange = (e) => setForm({ ...form, [e.target.name]: e.target.value });

  const handleAddSweet = async (e) => {
    e.preventDefault();
    try {
      await sweetsAPI.post("/add", { 
        ...form, 
        price: parseFloat(form.price), 
        quantity: parseInt(form.quantity) 
      });
      showMessage("Sweet added successfully!", "green");
      setForm({ name: "", category: "", price: "", quantity: "" });
      fetchSweets();
    } catch (err) {
      console.error(err);
      showMessage("Failed to add sweet", "red");
    }
  };

  const handleSearch = async (e) => {
    e.preventDefault();
    try {
      const params = {};
      if (search.name) params.name = search.name;
      if (search.category) params.category = search.category;
      if (search.min_price) params.min_price = search.min_price;
      if (search.max_price) params.max_price = search.max_price;

      const res = await sweetsAPI.get("/search", { params });
      setSweets(res.data);
      showMessage(`Found ${res.data.length} sweet(s)`, "green");
    } catch (err) {
      console.error(err);
      showMessage("No sweets found", "red");
      setSweets([]);
    }
  };

  const handleReset = () => {
    setSearch({ name: "", category: "", min_price: "", max_price: "" });
    fetchSweets();
  };

  return (
    <div className="dashboard">
      <h1>🍬 Sweet Shop</h1>
      {message && <div className={`message ${message.color}`}>{message.text}</div>}

      <form className="search-form" onSubmit={handleSearch}>
        <input name="name" placeholder="Name" value={search.name} onChange={handleSearchChange} />
        <input name="category" placeholder="Category" value={search.category} onChange={handleSearchChange} />
        <input name="min_price" placeholder="Min Price" type="number" value={search.min_price} onChange={handleSearchChange} />
        <input name="max_price" placeholder="Max Price" type="number" value={search.max_price} onChange={handleSearchChange} />
        <button type="submit">Search</button>
        <button type="button" onClick={handleReset}>Reset</button>
      </form>

      <form className="sweet-form" onSubmit={handleAddSweet}>
        <h3>Add New Sweet</h3>
        <input name="name" placeholder="Name" value={form.name} onChange={handleFormChange} />
        <input name="category" placeholder="Category" value={form.category} onChange={handleFormChange} />
        <input name="price" placeholder="Price" type="number" step="0.01" value={form.price} onChange={handleFormChange} />
        <input name="quantity" placeholder="Quantity" type="number" value={form.quantity} onChange={handleFormChange} />
        <button type="submit">Add Sweet</button>
      </form>

      {!sweets.length ? (
        <p>No sweets available</p>
      ) : (
        <div className="cards-container">
          {sweets.map((sweet) => (
            <div key={sweet.id} className={`sweet-card ${sweet.quantity <= 5 ? "low-stock" : ""}`}>
              <h3>{sweet.name}</h3>
              <p>Category: {sweet.category}</p>
              <p>Price: ${sweet.price}</p>
              <p>Quantity: {sweet.quantity}</p>
              <button className="purchase-btn" onClick={() => handlePurchase(sweet.id)} disabled={sweet.quantity <= 0}>
                {sweet.quantity > 0 ? "Purchase" : "Out of Stock"}
              </button>
            </div>
          ))}
        </div>
      )}
    </div>
  );
}
