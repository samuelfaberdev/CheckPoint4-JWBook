import Collapsible from "react-collapsible";

export default function FAQPage() {
  return (
    <div className="flex flex-col items-center">
      <div className="flex justify-center mb-10">
        <h2 className="text-white text-3xl font-bold">FAQ</h2>
      </div>
      <div className="w-[80%] flex flex-col">
        <Collapsible
          trigger="Comment démarrer une nouvelle aventure ?"
          triggerClassName="toto bg-[#F02828] text-white flex w-full font-medium text-2xl mb-4 p-4 rounded-lg"
          triggerOpenedClassName="toto bg-[#F02828] text-white flex w-full font-medium text-2xl mb-4 p-4 rounded-lg"
        >
          <p className="mb-4 pb-4 text-lg text-white border-b-2 border-[#F02828]">
            Pour cela il te suffit de cliquer sur le bouton &quot;Nouvelle
            partie&quot; dans la barre de navigation.
          </p>
        </Collapsible>
        <Collapsible
          trigger="Comment puis-je sauvegarder mon avancée ?"
          triggerClassName="bg-[#F02828] text-white flex w-full font-medium text-2xl mb-4 p-4 rounded-lg"
          triggerOpenedClassName="bg-[#F02828] text-white flex w-full font-medium text-2xl mb-4 p-4 rounded-lg"
        >
          <p className="mb-4 pb-4 text-lg text-white border-b-2 border-[#F02828]">
            Rien de plus simple : Il te suffit de cliquer sur
            &quot;Sauvegarder&quot; dans le menu de navigation à gauche.
          </p>
        </Collapsible>
        <Collapsible
          trigger="Comment puis-je charger ma partie ?"
          triggerClassName="bg-[#F02828] text-white flex w-full font-medium text-2xl mb-4 p-4 rounded-lg"
          triggerOpenedClassName="bg-[#F02828] text-white flex w-full font-medium text-2xl mb-4 p-4 rounded-lg"
        >
          <p className="mb-4 pb-4 text-lg text-white border-b-2 border-[#F02828]">
            Pour cela il faut cliquer sur &quot;Reprendre ma lecture&quot; dans
            le menu.
          </p>
        </Collapsible>
      </div>
    </div>
  );
}
