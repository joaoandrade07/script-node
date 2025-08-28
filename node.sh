#!/bin/sh  

make_a_node_api_project() {

	echo "Enter the project folder name or the full path where it should be created (press Enter to use the current directory):"
	read -r file
	
	echo "Enter the author name (press Enter to skip this step):"
	read -r authorName

	file=$(echo "$file" | xargs)
	authorName=$(echo "$authorName" | xargs)

	if [ -n "$file" ]; then
		mkdir "$file"
		cd "$file" || exit
	fi
	
	mkdir -p src
	mkdir -p dist
	npm init -y
	npm i -D typescript tsx tsup
	
	#archives
	touch .env
	echo "console.log('Hello World\!');" > src/server.ts
	touch README.md
	echo "node_modules/" > .gitignore
	
	#typescript config
	npx tsc --init > /dev/null 2>&1
	cat > tsconfig.json <<EOF
{
  "compilerOptions": {
    "target": "es6",
    "module": "commonjs",
    "outDir": "./dist",
    "strict": true,
    "esModuleInterop": true
  }
}
EOF
	
	#scripts node config
	if [ -n "$authorName" ]; then 
		npm pkg set author="$authorName"
	fi
	npm pkg delete scripts.test
	npm pkg set scripts.start:dev="tsx --env-file=.env src/server.ts"
	npm pkg set scripts.start:watch="tsx watch --env-file=.env src/server.ts" 
	npm pkg set scripts.dist="tsup src"
	npm pkg set scripts.start:dist="npm run dist && node --env-file=.env docs/server.js"
	
	echo "All settings have been made!"
	echo "Opening VS Code"
	code .
}

while :; do
	echo "Menu:"
	echo "1. Build node api project"
	echo "0. Exit"
	read -r entrance
	if [ "$entrance" -eq 0 ]; then
		echo "Bye!"
		break
	elif [ "$entrance" -eq 1 ]; then
		echo "Building your node project with typescript to make apis"
		make_a_node_api_project
		break
	else
		echo "Enter one of the available options!"
	fi
done
