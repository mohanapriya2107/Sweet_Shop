import { useState } from "react";
import { useNavigate, Link } from "react-router-dom";
import { backendAPI } from "../api";

export default function Login() {
  const [form, setForm] = useState({ email: "", password: "" });
  const [error, setError] = useState("");
  const navigate = useNavigate();

  const handleChange = (e) => {
    setForm({ ...form, [e.target.name]: e.target.value });
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setError("");

    try {
      const res = await backendAPI.post("/auth/login", form);
      console.log("Login successful:", res.data);
      localStorage.setItem("token", res.data.access_token);
      navigate("/dashboard");
    } catch (err) {
      console.error(err);
      setError("Login failed. Check credentials or register.");
    }
  };

  const handleAdminLoginRedirect = () => {
    navigate("/admin/login"); // Redirect to Admin login page
  };

  return (
    <div className="container" style={{ position: "relative" }}>
      {/* Admin login button on top-right */}
      <button
        onClick={handleAdminLoginRedirect}
        style={{
          position: "absolute",
          top: "10px",
          right: "10px",
          padding: "8px 12px",
          cursor: "pointer",
        }}
      >
        Login as Admin
      </button>

      <h2>🔑 Login</h2>
      <form onSubmit={handleSubmit}>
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
        <button type="submit">Login</button>
      </form>
      {error && <p style={{ color: "red" }}>{error}</p>}
      <p>
        Don’t have an account?{" "}
        <Link to="/register">
          <button>Register</button>
        </Link>
      </p>
    </div>
  );
}
