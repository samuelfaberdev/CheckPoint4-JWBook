import PropTypes from "prop-types";
import { Button } from "@mui/material";
import { useNavigate } from "react-router-dom";

export default function Page404() {
  const navigate = useNavigate();

  return (
    <div className="bg-[white] flex flex-row items-center justify-center h-[100vh] absolute top-0 w-full">
      <img
        height="800"
        className="flex"
        src="/assets/images/404_dino.png"
        alt=""
      />
      <div className="flex flex-col items-center justify-center gap-8">
        <h2 className="text-3xl">
          Hey !!! Tu m&apos;as trouvé{" "}
          <strong>
            {localStorage.getItem("userName")
              ? localStorage.getItem("userName")
              : "Aventurier"}
          </strong>{" "}
          !
        </h2>
        <p className="text-xl">
          Malheureusement cette page n&apos;existe pas ! Roaaaar !!!
        </p>
        <p className="text-xl">
          <strong>Erreur 404</strong>
        </p>
        <Button
          color="primary"
          variant="contained"
          onClick={() => {
            navigate(-1);
          }}
        >
          Revenir à la page précédente
        </Button>
      </div>
    </div>
  );
}

Page404.propTypes = {
  user: PropTypes.object.isRequired,
};
