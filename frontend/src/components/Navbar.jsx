import { Link } from "react-router-dom";
import { useNavigate } from "react-router-dom";
import PropTypes from "prop-types";

export default function Navbar() {
  const navigate = useNavigate();

  const logOut = () => {
    localStorage.clear();
    navigate("/");
    window.location.reload();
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
        <Link to="/" className="flex">
          <img
            className="px-3 h-[24px]"
            src="/assets/images/navbar/logo_newgame.png"
            alt=""
          />
          Nouvelle partie
        </Link>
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
        {/* <button className="flex">
          <img
            className="px-3"
            src="/assets/images/navbar/logo_parametre.svg"
            alt=""
          />
          Paramètres
        </button> */}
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

Navbar.propTypes = {
  setIsLogged: PropTypes.func.isRequired,
  user: PropTypes.object.isRequired,
};
