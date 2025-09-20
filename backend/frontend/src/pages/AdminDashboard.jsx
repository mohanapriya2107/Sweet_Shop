import { useState, useEffect } from "react";
import { sweetsAPI } from "../api";
import "./dashboard.css";

export default function AdminDashboard() {
  const [sweets, setSweets] = useState([]);
  const [message, setMessage] = useState("");
  const [editingSweetId, setEditingSweetId] = useState(null);
  const [form, setForm] = useState({ name: "", category: "", price: "", quantity: "" });
  const token = localStorage.getItem("admin_token");

  const showMessage = (text, color = "green") => {
    setMessage({ text, color });
    setTimeout(() => setMessage(""), 3000);
  };

  const fetchSweets = async () => {
    try {
      const res = await sweetsAPI.get("/", {
        headers: { Authorization: `Bearer ${token}` },
      });
      setSweets(res.data);
    } catch (err) {
      console.error(err);
      showMessage("Failed to fetch sweets", "red");
    }
  };

  const handleDeleteSweet = async (id) => {
    if (!window.confirm("Are you sure you want to delete this sweet?")) return;
    try {
      await sweetsAPI.delete(`/${id}`, {
        headers: { Authorization: `Bearer ${token}` },
      });
      showMessage("Sweet deleted successfully!", "green");
      fetchSweets();
    } catch (err) {
      console.error(err);
      showMessage("Failed to delete sweet", "red");
    }
  };

  const handleEditClick = (sweet) => {
    setEditingSweetId(sweet.id);
    setForm({
      name: sweet.name,
      category: sweet.category,
      price: sweet.price,
      quantity: sweet.quantity,
    });
  };

  const handleFormChange = (e) => {
    setForm({ ...form, [e.target.name]: e.target.value });
  };

  const handleUpdateSweet = async (e) => {
    e.preventDefault();
    if (!editingSweetId) return;
    try {
      await sweetsAPI.put(`/${editingSweetId}`, {
        ...form,
        price: parseFloat(form.price),
        quantity: parseInt(form.quantity),
      });
      showMessage("Sweet updated successfully!", "green");
      setForm({ name: "", category: "", price: "", quantity: "" });
      setEditingSweetId(null);
      fetchSweets();
    } catch (err) {
      console.error(err);
      showMessage("Failed to update sweet", "red");
    }
  };

  useEffect(() => {
    fetchSweets();
  }, []);

  return (
    <div className="dashboard">
      <h1>🛡️ Admin Dashboard</h1>
      {message && <div style={{ color: message.color }}>{message.text}</div>}

      {editingSweetId && (
        <div className="edit-form">
          <h2>Restock Sweet</h2>
          <form onSubmit={handleUpdateSweet}>
            <input name="name" value={form.name} onChange={handleFormChange} placeholder="Name" />
            <input name="category" value={form.category} onChange={handleFormChange} placeholder="Category" />
            <input name="price" type="number" step="0.01" value={form.price} onChange={handleFormChange} placeholder="Price" />
            <input name="quantity" type="number" value={form.quantity} onChange={handleFormChange} placeholder="Quantity" />
            <button type="submit">Update Sweet</button>
            <button type="button" onClick={() => setEditingSweetId(null)}>Cancel</button>
          </form>
        </div>
      )}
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

              <div className="admin-actions">
                <button onClick={() => handleDeleteSweet(sweet.id)}>Delete</button>
                <button onClick={() => handleEditClick(sweet)}>Restock</button>
              </div>
            </div>
          ))}
        </div>
      )}
    </div>
  );
}
