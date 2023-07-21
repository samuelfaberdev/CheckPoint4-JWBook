import { Link } from "react-router-dom";
import { useState } from "react";
import axios from "axios";

export default function LoginPage() {
  const API = import.meta.env.VITE_BACKEND_URL;
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");

  const handleLogin = async (e) => {
    e.preventDefault();
    try {
      const res = await axios.post(
        `${API}/login`,
        {
          email: email,
          password: password,
        },
        { withCredentials: true }
      );
      localStorage.setItem("userId", res.data.user.id);
      localStorage.setItem("userName", res.data.user.name);
      localStorage.setItem("userEmail", res.data.user.email);
      window.location.reload();
    } catch (error) {
      console.error(error);
    }
  };

  return (
    <div className="flex h-[100vh] w-full">
      <div className="bg-main bg-cover bg-center w-[60%]" />
      <div className="flex flex-col justify-center items-center w-[40%] bg-black">
        <form
          className="flex flex-col gap-4 text-xl w-[60%]"
          onSubmit={handleLogin}
        >
          <label className="text-white" htmlFor="email">
            Email
          </label>
          <input
            className="login-input"
            onChange={(e) => setEmail(e.target.value)}
            required
            type="email"
            id="email"
          />
          <label className="text-white" htmlFor="password">
            Mot de passe
          </label>
          <input
            className="login-input"
            onChange={(e) => setPassword(e.target.value)}
            required
            type="password"
            id="password"
          />
          <button className="login-button" type="submit">
            Se connecter
          </button>
        </form>
        <div className="mt-4 flex flex-row w-[60%] justify-between">
          <Link className="text-[#F02828]" to="#">
            Mot de passe oublié ?
          </Link>
          <Link className="text-[#F02828]" to="/signup">
            Inscription
          </Link>
        </div>
      </div>
    </div>
  );
}
