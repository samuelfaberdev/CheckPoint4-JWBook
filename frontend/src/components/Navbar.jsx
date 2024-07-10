import { Link } from "react-router-dom";
import { useNavigate } from "react-router-dom";
import { toast } from "react-toastify";
import { useContext } from "react";
import ChapitreContext from "../contexts/ChapitreContext";
import axios from "axios";

export default function Navbar() {
  const API = import.meta.env.VITE_BACKEND_URL;
  const navigate = useNavigate();
  const { chapitre } = useContext(ChapitreContext);

  const getSauvegarde = localStorage.getItem("sauvegarde");

  const logOut = () => {
    localStorage.clear();
    navigate("/");
    window.location.reload();
  };

  const handleNewGame = () => {
    toast.success("Lancement de la nouvelle partie en cours !", {
      position: "top-center",
      autoClose: 2000,
      hideProgressBar: false,
      closeOnClick: true,
      pauseOnHover: true,
      draggable: true,
      progress: undefined,
      theme: "dark",
    });
    setTimeout(() => {
      navigate(`/chapitre/1`);
      window.location.reload();
    }, 2000);
  };

  const handleSave = async () => {
    toast.success("Avancée sauvegardée !", {
      position: "top-center",
      autoClose: 2000,
      hideProgressBar: false,
      closeOnClick: true,
      pauseOnHover: true,
      draggable: true,
      progress: undefined,
      theme: "dark",
    });
    localStorage.setItem("sauvegarde", chapitre.id);
    try {
      await axios.put(
        `${API}/save/${localStorage.getItem("userId")}`,
        {
          save: chapitre.id,
        },
        { withCredentials: true }
      );
    } catch (error) {
      console.error(error);
    }
  };

  const handleLoad = () => {
    toast.success("Chargement de la dernière sauvegarde en cours !", {
      position: "top-center",
      autoClose: 2000,
      hideProgressBar: false,
      closeOnClick: true,
      pauseOnHover: true,
      draggable: true,
      progress: undefined,
      theme: "dark",
    });
    setTimeout(() => {
      navigate(`/chapitre/${getSauvegarde}`);
      window.location.reload();
    }, 2000);
  };

  return (
    <div className="bg-[black] text-white flex flex-col w-64 p-8 h-[100vh] fixed justify-between font-bold">
      <div className="flex flex-col gap-12">
        <img
          className="border-4 rounded-full"
          src="/assets/logo_jw.png"
          alt="Logo Jurassic World"
        />
        <h1 className="text-center text-2xl font-bold">
          Bienvenue
          <br />
          {localStorage.getItem("userName")}
        </h1>
        <button onClick={() => navigate("/")} className="flex">
          <img
            className="px-3 h-[24px]"
            src="/assets/images/navbar/logo_home.png"
            alt=""
          />
          Home
        </button>
        <button onClick={handleNewGame} className="flex">
          <img
            className="px-3 h-[24px]"
            src="/assets/images/navbar/logo_newgame.png"
            alt=""
          />
          Commencer à lire
        </button>
        {import.meta.env.VITE_FRONTEND_URL !== window.location.href &&
          import.meta.env.VITE_FRONTEND_URL + "faq" !== window.location.href &&
          import.meta.env.VITE_FRONTEND_URL + "profil" !==
            window.location.href && (
            <button onClick={handleSave} className="flex">
              <img
                className="px-3 h-[24px]"
                src="/assets/images/navbar/logo_savegame.png"
                alt=""
              />
              Sauvegarder
            </button>
          )}
        {getSauvegarde && (
          <button onClick={handleLoad} className="flex">
            <img
              className="px-3 h-[24px]"
              src="/assets/images/navbar/logo_loadgame.png"
              alt=""
            />
            Recharger lecture
          </button>
        )}
      </div>
      <div className=" flex flex-col gap-8">
        <Link to="/faq" className="flex">
          <img
            className="px-3"
            src="/assets/images/navbar/logo_faq.svg"
            alt=""
          />
          FAQ
        </Link>
        <Link to="/profil" className="flex">
          <img
            className="px-3"
            src="/assets/images/navbar/logo_parametre.svg"
            alt=""
          />
          Profil
        </Link>
        <button onClick={logOut} className="flex">
          <img
            className="px-3"
            src="/assets/images/navbar/logo_deconnexion.svg"
            alt=""
          />
          Déconnexion
        </button>
      </div>
    </div>
  );
}
