import { Routes, Route } from "react-router-dom";
import { useState } from "react";
import { ToastContainer } from "react-toastify";
import "react-toastify/dist/ReactToastify.css";

// import des layouts
import LayoutConnect from "./layouts/LayoutConnect";
import LayoutMain from "./layouts/LayoutMain";

// import des pages
import HomePage from "./pages/HomePage";
import ChapitrePage from "./pages/ChapitrePage";
import LoginPage from "./pages/LoginPage";
import SignUpPage from "./pages/SignUpPage";
import FAQPage from "./pages/FAQPage";
import ParamPage from "./pages/ParamPage";

// import des contexts
import ChapitreContext from "./contexts/ChapitreContext";

// import de la 404
import Page404 from "./pages/Page404";

// import du CSS
import "./App.css";

function App() {
  const [chapitre, setChapitre] = useState({ id: 1 });

  const getUserName = localStorage.getItem("userName");
  const getEmail = localStorage.getItem("userEmail");

  return getUserName && getEmail ? (
    // Routes principales une fois loggé
    <ChapitreContext.Provider value={{ chapitre, setChapitre }}>
      <LayoutMain>
        <Routes>
          <Route path="/" element={<HomePage />} />
          <Route path="/chapitre/:id" element={<ChapitrePage />} />
          <Route path="/faq" element={<FAQPage />} />
          <Route path="/profil" element={<ParamPage />} />
          <Route path="*" element={<Page404 />} />
        </Routes>
        <ToastContainer />
      </LayoutMain>
    </ChapitreContext.Provider>
  ) : (
    // Routes de connexion et oublie mot de passe
    <LayoutConnect>
      <Routes>
        <Route path="/" element={<LoginPage />} />
        <Route path="/signup" element={<SignUpPage />} />
        <Route path="*" element={<Page404 />} />
      </Routes>
      <ToastContainer />
    </LayoutConnect>
  );
}

export default App;
