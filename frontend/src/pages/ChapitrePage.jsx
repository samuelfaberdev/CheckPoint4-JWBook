import { useParams, useNavigate } from "react-router-dom";
import axios from "axios";
import { useEffect, useState } from "react";
import { ToastContainer, toast } from "react-toastify";
import "react-toastify/dist/ReactToastify.css";

export default function ChapitrePage() {
  const API = import.meta.env.VITE_BACKEND_URL;
  const { id } = useParams();
  const navigate = useNavigate();
  const [isLoading, setIsLoading] = useState(true);
  const [chapitre, setChapitre] = useState({
    id: id,
  });

  useEffect(() => {
    const fetchData = async () => {
      try {
        const data = await axios.get(`${API}/chapters/${id}`);
        console.log(data.data.chapter);
        setChapitre(data.data.chapter);
        setIsLoading(false);
      } catch (error) {
        console.error(error);
      }
    };
    fetchData();
  }, [isLoading]);

  const handleInputSubmit = (e) => {
    e.preventDefault();
    if (
      +document.querySelector(".chapter-input").value === chapitre.choice1goto
    ) {
      toast.success("Bien joué !", {
        position: "top-center",
        autoClose: 3000,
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
        autoClose: 3000,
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
            onSubmit={handleInputSubmit}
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
        ) : (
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
      <ToastContainer />
    </div>
  );
}
