import axios from "axios";

// Get latest token before each request
const getToken = () => localStorage.getItem("token");

// General backend instance (for login/register)
export const backendAPI = axios.create({
  baseURL: "http://localhost:8000",
  headers: { "Content-Type": "application/json" },
});

// Sweet-specific API (for dashboard actions)
export const sweetsAPI = axios.create({
  baseURL: "http://localhost:8000/sweets",
});

sweetsAPI.interceptors.request.use((config) => {
  const token = localStorage.getItem("token");
  if (token) config.headers.Authorization = `Bearer ${token}`;
  return config;
});

