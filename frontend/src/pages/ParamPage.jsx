import { useState } from "react";
import axios from "axios";
import { toast } from "react-toastify";

export default function ParamPage() {
  const API = import.meta.env.VITE_BACKEND_URL;
  const [pseudo, setPseudo] = useState(localStorage.getItem("userName"));
  const [email, setEmail] = useState(localStorage.getItem("userEmail"));
  const [password, setPassword] = useState("");

  const handleUpdateProfil = async (e) => {
    e.preventDefault();
    try {
      await axios.post(
        `${API}/login`,
        {
          email: localStorage.getItem("userEmail"),
          password: password,
        },
        { withCredentials: true }
      );
      try {
        await axios.put(
          `${API}/users/${localStorage.getItem("userId")}`,
          {
            name: pseudo,
            email: email,
          },
          { withCredentials: true }
        );
        toast.success("Profil correctement mis à jour !", {
          position: "top-center",
          autoClose: 2000,
          hideProgressBar: false,
          closeOnClick: true,
          pauseOnHover: true,
          draggable: true,
          progress: undefined,
          theme: "dark",
        });
        localStorage.setItem("userName", pseudo);
        localStorage.setItem("userEmail", email);
      } catch (error) {
        console.error(error);
      }
      setTimeout(() => {
        window.location.reload();
      }, 2000);
    } catch (error) {
      toast.warn("Mauvais mot de passe !", {
        position: "top-center",
        autoClose: 2000,
        hideProgressBar: false,
        closeOnClick: true,
        pauseOnHover: true,
        draggable: true,
        progress: undefined,
        theme: "dark",
      });
      console.error(error);
    }
  };

  const handleSaveErase = async () => {
    try {
      await axios.post(
        `${API}/login`,
        {
          email: localStorage.getItem("userEmail"),
          password: password,
        },
        { withCredentials: true }
      );
      try {
        toast.success("Sauvegarde supprimée !", {
          position: "top-center",
          autoClose: 2000,
          hideProgressBar: false,
          closeOnClick: true,
          pauseOnHover: true,
          draggable: true,
          progress: undefined,
          theme: "dark",
        });
        await axios.put(
          `${API}/save/${localStorage.getItem("userId")}`,
          {
            save: null,
          },
          { withCredentials: true }
        );
        localStorage.removeItem("sauvegarde");
      } catch (error) {
        console.error(error);
      }
      setTimeout(() => {
        window.location.reload();
      }, 2000);
    } catch (error) {
      toast.warn("Mauvais mot de passe !", {
        position: "top-center",
        autoClose: 2000,
        hideProgressBar: false,
        closeOnClick: true,
        pauseOnHover: true,
        draggable: true,
        progress: undefined,
        theme: "dark",
      });
      console.error(error);
    }
  };

  return (
    <div className="flex flex-col text-white items-center justify-center h-full gap-4">
      <h1 className="text-4xl">Modifier votre profil</h1>
      <form
        className="flex flex-col gap-4 text-xl w-[60%]"
        onSubmit={handleUpdateProfil}
      >
        <label className="text-white" htmlFor="pseudo">
          Pseudo
        </label>
        <input
          className="login-input"
          onChange={(e) => setPseudo(e.target.value)}
          type="text"
          id="pseudo"
          defaultValue={`${localStorage.getItem("userName")}`}
        />
        <label className="text-white" htmlFor="email">
          Email (non modifiable)
        </label>
        <input
          className="login-input"
          onChange={(e) => setEmail(e.target.value)}
          type="email"
          id="email"
          defaultValue={`${localStorage.getItem("userEmail")}`}
          disabled
        />
        <label className="text-white" htmlFor="password">
          Mot de passe actuel
        </label>
        <input
          required
          className="login-input"
          onChange={(e) => setPassword(e.target.value)}
          type="password"
          id="password"
        />
        <div className="flex justify-around">
          <button className="login-button" type="submit">
            Modifier mon profil
          </button>
          <button
            onClick={handleSaveErase}
            className="login-button"
            type="button"
          >
            Effacer ma sauvegarde
          </button>
        </div>
      </form>
    </div>
  );
}
