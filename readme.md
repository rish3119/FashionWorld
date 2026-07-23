# FashionWorld - Fiori Application

FashionWorld is a SAP CAP (Cloud Application Programming) project integrated with SAP Fiori annotations.  
It demonstrates how to build a modern business application with CDS models, HANA Cloud deployment, and Fiori UI services.

---

## 🚀 Project Overview
- **CAP Backend**: Built with `@sap/cds` and `@cap-js/hana`.
- **Database Layer**: Deployed to SAP HANA Cloud using `@sap/hdi-deploy`.
- **UI Layer**: Fiori Elements application generated from CDS annotations.
- **Annotations**: CDS services enriched with Fiori annotations for smart tables, object pages, and value helps.

---

## 📂 Project Structure
FashionWorld/
├── app/                # Fiori application (UI)
├── db/                 # Database artifacts (HDI container)
│   ├── src/            # Generated HDB artifacts
│   └── package.json    # Deployment config for HDI
├── srv/                # Service layer (CDS services)
├── package.json        # Root CAP project config
└── README.md           # Project documentation


---

## ⚙️ Prerequisites
- Node.js (>= 18)
- SAP CAP SDK (`@sap/cds`)
- SAP HANA Cloud instance
- SAP Business Application Studio or VS Code with CAP plugins

---

## ▶️ Running Locally
1. Install dependencies:
   ```bash
   npm install


Start CAP server:

bash
cds watch
Open the Fiori app at:

Code
http://localhost:4004/fiori.html
📦 Deployment
Build the project:

bash
cds build
Deploy DB artifacts:

bash
cd db
npm run deploy
Push to SAP BTP Cloud Foundry:

bash
cf push
🌟 Features
Smart tables with CDS annotations

Fiori object pages for Fashion Items

Localization support for currencies

HANA Cloud persistence with HDI container

🤝 Contributing
Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change.

📜 License
This project is licensed under the MIT License.

Code

---

This README gives your repo a **professional look** and makes it clear how to run, deploy, and contribute.  

Would you like me to also add a **section with sample CDS annotations** (like `@UI.lineItem` and `@UI.selectionField`) so that anyone browsing your repo immediately sees how Fiori annotations are applied? That would make the README even more compelling.  

You can choose: [add CDS annotation examples](ca://s?q=Add_CDS_annotation_examples_i

## Learn More

Learn more at <https://cap.cloud.sap>.
