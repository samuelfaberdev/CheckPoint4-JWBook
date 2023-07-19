import { Routes, Route } from "react-router-dom";
import { useState } from "react";

// import des layouts
import LayoutMain from "./layouts/LayoutMain";
import LayoutConnect from "./layouts/LayoutConnect";

// import des pages
import TestPage from "./pages/TestPage";
// import des composants

// import de la 404
import Page404 from "./pages/Page404";

// import du CSS
import "./App.css";

function App() {
  const [isLogged, setIsLogged] = useState(false);

  return isLogged ? (
    // Routes principales une fois loggé
    <LayoutMain setIsLogged={setIsLogged}>
      <Routes>
        <Route path="/book" element={<TestPage />} />
        <Route path="*" element={<Page404 />} />
      </Routes>
    </LayoutMain>
  ) : (
    // Routes de connexion et oublie mot de passe
    <LayoutConnect>
      <Routes>
        <Route path="/" element={<TestPage />} />
        <Route path="*" element={<Page404 />} />
      </Routes>
    </LayoutConnect>
  );
}

export default App;
