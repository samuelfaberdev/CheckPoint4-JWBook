import PropTypes from "prop-types";
import Navbar from "../components/Navbar";

export default function Layout({ children }) {
  return (
    <>
      <Navbar />
      <main className="bg-main bg-no-repeat bg-cover h-[100vh] overflow-y-auto ml-64">
        <div className="bg-[#000000CC] h-[100vh] pt-10">{children}</div>
      </main>
    </>
  );
}

Layout.propTypes = {
  children: PropTypes.node.isRequired,
};
