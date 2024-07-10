import { Link } from "react-router-dom";
import { useState } from "react";
import axios from "axios";
import { toast } from "react-toastify";

export default function SignUpPage() {
  const API = import.meta.env.VITE_BACKEND_URL;
  const [pseudo, setPseudo] = useState("");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [passwordVerify, setPasswordVerify] = useState("");

  const handleRegister = async (e) => {
    e.preventDefault();
    if (password !== passwordVerify) {
      toast.warn("Le mot de passe et sa vérification ne concorde pas !", {
        position: "top-center",
        autoClose: 2000,
        hideProgressBar: false,
        closeOnClick: true,
        pauseOnHover: true,
        draggable: true,
        progress: undefined,
        theme: "dark",
      });
    } else {
      try {
        const res = await axios.post(
          `${API}/users`,
          {
            name: pseudo,
            email: email,
            password: password,
          },
          { withCredentials: true }
        );

        console.info(res.data.message);
      } catch (error) {
        console.error(error);
      }
      window.location.href = "/";
    }
  };

  return (
    <div className="flex h-[100vh] w-full">
      <div className="bg-main bg-cover bg-center w-[60%]" />
      <div className="flex flex-col justify-center items-center w-[40%] bg-black">
        <form
          className="flex flex-col gap-4 text-xl w-[60%]"
          onSubmit={handleRegister}
        >
          <label className="text-white" htmlFor="pseudo">
            Pseudo
          </label>
          <input
            className="login-input"
            onChange={(e) => setPseudo(e.target.value)}
            required
            type="text"
            id="pseudo"
          />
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
          <label className="text-white" htmlFor="password-verify">
            Vérification du mot de passe
          </label>
          <input
            className="login-input"
            onChange={(e) => setPasswordVerify(e.target.value)}
            required
            type="password"
            id="password-verify"
          />
          <div className="flex justify-around">
            <button className="login-button" type="submit">
              S&apos;enregistrer
            </button>
          </div>
        </form>
        <div className="mt-4 flex justify-end w-[60%]">
          <Link className="text-[#F02828]" to="/">
            Vous avez déjà un compte ? Se connecter
          </Link>
        </div>
      </div>
    </div>
  );
}
