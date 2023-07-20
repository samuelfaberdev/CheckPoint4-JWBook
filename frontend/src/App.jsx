import { Routes, Route } from "react-router-dom";
import { useState } from "react";

// import des layouts
import LayoutConnect from "./layouts/LayoutConnect";

// import des pages
import TestPage from "./pages/TestPage";
import LoginPage from "./pages/LoginPage";
import SignUpPage from "./pages/SignUpPage";
import FAQPage from "./pages/FAQPage";

// import des composants
import Navbar from "./components/Navbar";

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
    <>
      <Navbar user={user} />
      <main className="bg-main bg-no-repeat bg-cover h-[100vh] overflow-y-auto ml-64">
        <div className="bg-[#000000CC] h-[100vh] pt-10">
          <Routes>
            <Route path="/" element={<TestPage />} />
            <Route path="/faq" element={<FAQPage />} />
            <Route path="*" element={<Page404 />} />
          </Routes>
        </div>
      </main>
    </>
  ) : (
    // Routes de connexion et oublie mot de passe
    <LayoutConnect>
      <Routes>
        <Route
          path="/"
          element={
            <LoginPage
              user={user}
              setUser={setUser}
            />
          }
        />
        <Route path="/signup" element={<SignUpPage />} />
        <Route path="*" element={<Page404 />} />
      </Routes>
    </LayoutConnect>
  );
}

export default App;
