import PropTypes from "prop-types";
import Navbar from "../components/Navbar";

export default function Layout({ children }) {
  return (
    <>
      <Navbar />
      <main className="bg-no-repeat bg-right h-[100vh] overflow-y-auto ml-64 pt-10">
        {children}
      </main>
    </>
  );
}

Layout.propTypes = {
  children: PropTypes.node.isRequired,
  setIsLogged: PropTypes.func.isRequired,
};
