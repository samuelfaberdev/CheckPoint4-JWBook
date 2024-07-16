import axios from "axios";
import { useContext, useEffect, useState } from "react";
import { useNavigate, useParams } from "react-router-dom";
import { toast } from "react-toastify";
import ChapitreContext from "../contexts/ChapitreContext";

export default function ChapitrePage() {
  const API = import.meta.env.VITE_BACKEND_URL;
  const navigate = useNavigate();
  const { id } = useParams();

  const [isLoading, setIsLoading] = useState(true);
  const { chapitre, setChapitre } = useContext(ChapitreContext);

  useEffect(() => {
    const fetchData = async () => {
      try {
        const data = await axios.get(`${API}/chapters/${id}`, {
          withCredentials: true,
        });
        setChapitre(data.data.chapter);
        setIsLoading(false);
      } catch (error) {
        console.error(error);
      }
    };
    fetchData();
  }, [isLoading, id, setChapitre, API]);

  const handleVictory = () => {
    toast.success(
      "Bravo ! Tu as fini cette aventure avec brio ! A bientôt pour une autre aventure !",
      {
        position: "top-center",
        autoClose: 2000,
        hideProgressBar: false,
        closeOnClick: true,
        pauseOnHover: true,
        draggable: true,
        progress: undefined,
        theme: "dark",
      }
    );
    setTimeout(() => {
      navigate(`/`);
      window.location.reload();
    }, 2000);
  };

  const handleCodeSubmit = (e) => {
    e.preventDefault();
    if (
      +document.querySelector(".chapter-input").value === chapitre.choice1goto
    ) {
      toast.success("Bien joué !", {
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
        navigate(`/chapitre/${chapitre.choice1goto}`);
        window.location.reload();
      }, 3000);
    } else {
      toast.warn("Essaye encore !", {
        position: "top-center",
        autoClose: 2000,
        hideProgressBar: false,
        closeOnClick: true,
        pauseOnHover: true,
        draggable: true,
        progress: undefined,
        theme: "dark",
      });
    }
  };
  if (!isLoading) {
    setTimeout(() => {
      document.querySelector("#chapitre").innerHTML = chapitre.content;
    }, 100);
  }

  if (isLoading) {
    return (
      <div className="flex text-white justify-center h-full">
        <h1 className="text-3xl">Page en cours de chargement</h1>
      </div>
    );
  }
  return (
    <div className="flex text-white justify-center h-full p-4">
      <div className="flex flex-col items-center gap-4 w-full">
        <h1 className="text-3xl">Chapitre {chapitre.id}</h1>
        <div id="chapitre" className="chapter">
          En cours de chargement...
        </div>
        {chapitre.input === 1 ? (
          <form
            onSubmit={handleCodeSubmit}
            className="flex flex-col items-center justify-center gap-4"
          >
            <input
              required
              type="number"
              id="code"
              name="code"
              default="Entrer un nombre"
              className="chapter-input"
            />
            <button type="submit" className="chapter-button">
              {chapitre.choice1content}
            </button>
          </form>
        ) : chapitre.id !== 11 ? (
          <button
            onClick={() => {
              navigate(`/chapitre/${chapitre.choice1goto}`);
              window.location.reload();
            }}
            type="button"
            className="chapter-button"
          >
            {chapitre.choice1content}
          </button>
        ) : (
          <button
            onClick={handleVictory}
            type="button"
            className="chapter-button"
          >
            {chapitre.choice1content}
          </button>
        )}

        {chapitre.choice2content !== null && (
          <button
            onClick={() => {
              navigate(`/chapitre/${chapitre.choice2goto}`);
              window.location.reload();
            }}
            type="button"
            className="chapter-button"
          >
            {chapitre.choice2content}
          </button>
        )}
        {chapitre.choice3content !== null && (
          <button
            onClick={() => {
              navigate(`/chapitre/${chapitre.choice3goto}`);
              window.location.reload();
            }}
            type="button"
            className="chapter-button"
          >
            {chapitre.choice3content}
          </button>
        )}
      </div>
    </div>
  );
}
