import { Routes, Route } from "react-router-dom";
import { useState } from "react";
import { ToastContainer } from "react-toastify";

// import des layouts
import LayoutConnect from "./layouts/LayoutConnect";
import LayoutMain from "./layouts/LayoutMain";

// import des pages
import HomePage from "./pages/HomePage";
import ChapitrePage from "./pages/ChapitrePage";
import LoginPage from "./pages/LoginPage";
import SignUpPage from "./pages/SignUpPage";
import FAQPage from "./pages/FAQPage";

// import des composants

// import de la 404
import Page404 from "./pages/Page404";

// import du CSS
import "./App.css";

function App() {
  const [user, setUser] = useState({
    name: "Aventurier",
  });

  const getUserName = localStorage.getItem("userName");
  const getEmail = localStorage.getItem("userEmail");

  console.log(user);

  return getUserName && getEmail ? (
    // Routes principales une fois loggé
    <LayoutMain>
      <Routes>
        <Route path="/" element={<HomePage />} />
        <Route path="/chapitre/:id" element={<ChapitrePage />} />
        <Route path="/faq" element={<FAQPage />} />
        <Route path="*" element={<Page404 />} />
      </Routes>
      <ToastContainer />
    </LayoutMain>
  ) : (
    // Routes de connexion et oublie mot de passe
    <LayoutConnect>
      <Routes>
        <Route path="/" element={<LoginPage user={user} setUser={setUser} />} />
        <Route path="/signup" element={<SignUpPage />} />
        <Route path="*" element={<Page404 />} />
      </Routes>
      <ToastContainer />
    </LayoutConnect>
  );
}

export default App;
