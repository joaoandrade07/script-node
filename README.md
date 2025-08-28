# Node.js Project Initializer

A shell script to quickly set up Node.js projects with TypeScript. Currently optimized for API projects, but future updates will include support for other project types, such as React applications.

---

## 🚀 Features

* Quickly create a Node.js project folder or use an existing directory
* Initialize `package.json` automatically
* Optional author setup
* Install and configure TypeScript, tsx, and tsup
* Create basic folder structure (`src` and `dist`)
* Setup `.env`, `.gitignore`, and `README.md`
* Generate `tsconfig.json` with recommended settings
* Add ready-to-use npm scripts
* Optionally open the project in VS Code

---

## 🛠 NPM Scripts

| Script  | Description                                  | Example Usage   |
| ------- | -------------------------------------------- | --------------- |
| `dev`   | Run the server in development mode using tsx | `npm run dev`   |
| `watch` | Watch files and restart automatically        | `npm run watch` |
| `dist`  | Build the project into the `dist` folder     | `npm run dist`  |
| `start` | Run the compiled project in production mode  | `npm start`     |

---

## 📦 Usage

### 1️⃣ Clone this repository or download the script

```bash
git clone https://github.com/joaoandrade07/script-node.git
cd script-node
```

### 2️⃣ Make the script executable

```bash
chmod +x node.sh
```

### 3️⃣ Run the script

```bash
./node.sh
```

### 4️⃣ Follow the prompts

* **Project folder**: Enter the folder name or full path (press Enter to use the current directory)
* **Author name**: Enter the author name (press Enter to skip)

### 5️⃣ After completion

* Your project will have the folder structure ready:

```
src/
  server.ts
 dist/
 .env
 .gitignore
 README.md
 tsconfig.json
 package.json
```

* If VS Code is installed, the script will open it automatically.

### 6️⃣ Optional: Add the script to your PATH

You can make the script globally accessible by adding its folder to your PATH. Example:

```bash
# Move the script to a folder, e.g., ~/.scripts
mkdir -p ~/.scripts
mv node.sh ~/.scripts/

# Add to PATH temporarily
export PATH="$HOME/.scripts:$PATH"

# To make it permanent, add the export line to your ~/.bashrc or ~/.zshrc
```

After this, you can run the script from anywhere using:

```bash
node.sh
```

---

## 🟢 Future Plans

* Add support for React projects
* Add templates for Express, GraphQL, and other Node.js frameworks
* Customize TypeScript, ESLint, and Prettier configurations

---

## ✅ Requirements

* Node.js (version >= 18 recommended)
* npm (version >= 7 recommended)
* VS Code (optional, if you want the script to open it automatically)

---

## 📝 License

MIT License
