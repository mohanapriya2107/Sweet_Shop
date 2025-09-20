import { useState } from "react";
import { useNavigate, Link } from "react-router-dom";
import { backendAPI } from "../api"; // ✅ use backendAPI for auth

export default function Register() {
  const [form, setForm] = useState({ username: "", email: "", password: "" });
  const [error, setError] = useState("");
  const navigate = useNavigate();

  const handleChange = (e) => {
    setForm({ ...form, [e.target.name]: e.target.value });
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setError("");

    try {
      const res = await backendAPI.post("/auth/register", form); // ✅ backendAPI
      console.log("Registration successful:", res.data);
      navigate("/login"); // redirect to login
    } catch (err) {
      console.error(err);
      setError("Registration failed. Try again with different email/username.");
    }
  };

  return (
    <div className="container">
      <h2>🍬 Register</h2>

      <form onSubmit={handleSubmit}>
        <input
          type="text"
          name="username"
          placeholder="Username"
          value={form.username}
          onChange={handleChange}
        />
        <input
          type="email"
          name="email"
          placeholder="Email"
          value={form.email}
          onChange={handleChange}
        />
        <input
          type="password"
          name="password"
          placeholder="Password"
          value={form.password}
          onChange={handleChange}
        />
        <button type="submit">Sign Up</button>
      </form>

      {error && <p style={{ color: "red" }}>{error}</p>}

      <p>
        Already have an account?{" "}
        <Link to="/login">
          <button>Login</button>
        </Link>
      </p>
    </div>
  );
}
