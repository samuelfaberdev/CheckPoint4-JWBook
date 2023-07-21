import { toast } from "react-toastify";
import { useNavigate } from "react-router-dom";

export default function ChapitrePage() {
  const navigate = useNavigate();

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
    const getSauvegarde = localStorage.getItem("sauvegarde");
    setTimeout(() => {
      navigate(`/chapitre/${getSauvegarde}`);
      window.location.reload();
    }, 2000);
  };

  return (
    <div className="flex flex-col text-white items-center justify-center h-full gap-4">
      <h1 className="text-4xl">
        Bienvenue dans Jurassic World : La Colo du Crétacé !
      </h1>
      <h2 className="text-2xl">L&apos;aventure dont tu es le héro !</h2>
      <button onClick={handleNewGame} type="button" className="chapter-button">
        Commencer la lecture
      </button>
      {localStorage.getItem("sauvegarde") && (
        <button onClick={handleLoad} type="button" className="chapter-button">
          Charger la dernière sauvegarde
        </button>
      )}
    </div>
  );
}
