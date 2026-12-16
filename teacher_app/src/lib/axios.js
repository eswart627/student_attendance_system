import axios from "axios";

const api = axios.create({
  // baseURL: "http://localhost:3000/api",
  baseURL: "https://student-attendance-system-8rj0.onrender.com/api",
  headers: { "Content-Type": "application/json" },
});

export default api;
