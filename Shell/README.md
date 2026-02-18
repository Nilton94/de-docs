# Commands
* **Run container first time**
    - docker run --name container-shell-script -it -v "${PWD}/scripts:/scripts" shell-script /bin/bash
* **Start existing container**
    - docker start container-shell-script -i
    - docker exec -it container-shell-script bash

# Notes:
## Chapter 1
### Introduction
* In terminal, $ is for regular users, and # represents the admin
* A shell script is a text file the begins with a shebang, that points to the interpreter path
```sh
    #!/bin/bash
    # #!        -> prefixed to the interpreter path
    # /bin/bash -> interpreter command path for Bash
```
* Ways of execution:
    * Run the script as CLI argument to bash (shebang not required)
        ```sh
            bash first-script
        ```
    * Grand execution permission to the script so it becomes executable (with or without .sh extension, with shebang). With .sh extension, shebang is not needed.
        ```sh
            chmod a+x first-script.sh
            ./first-script.sh
        ```
    * Shell settings exists in ~/.bashrc or bash_profile
    * Shell commands history exists in ~/.bash_history
* Semicolon separates commands
    ```sh
        cmd1; cmd2
        # cmd1
        # cmd2
    ```
* Echo
    * Printing in the terminal can be with double or single quotes
    * Puts a newline at the end of every echo invocation by default
    * To avoid newlines, use -n
    * Accepts scape sequences as double quoted strings as argument. Without this, \t will be printed as string, for example
        - \n: newline
        - \t: tab
    ```sh
        echo -e "string containing escape sequences"
    ```
* printf
    * Print formatted strings
    * Dont add newlines by default. Need \n
    * Format substitutions types:
        - %s: Substitutes a string.
        - %d: Substitutes an integer (decimal).
        - %f: Substitutes a floating-point number.
        - %c: Substitutes a single character.
* Colored output
    * Colors represented by codes
        - reset = 0
        - black = 30
        - blue = 34
        - background blue = 44
    * The command should be
        - \e[{1};{color code}m <text> \e[{color code to reset}m
            - \e[ starts the scape sequence
            - 1 is for bold/bright text. Optional
            - m end the sequence
        - Ex: echo -e "\e[1;31m This is red text \e[0m"
* Variables and env variables
    * Every variable value is string in Bash
    * Special variables are called environment variables
        - To see all env variables, type env
    * Assign value to a variable
        * var=value
        * values with space, etc, need to be in quotes
        * OBS: var = value is a **equality operation**
    * To set a env variable, use the command export
        * This make the env variable available for everyone using the current shell
    * PATH
        * Delimited by ":"
        * When given a command for execution, the shell automatically searches for the executable in the list of directories in the environment variable PATH
        * Located in /etc/environment, /etc/profile or ~/.bashrc
        * To add a new path to the PATH environment, we can do:
            - export PATH="$PATH:/home/user/bin"
        * Known env variables
            - HOME
            - PWD
            - USER
            - UID: check if the user is super user (value 0)
            - SHELL
        * Quotes are important when printing env vars
            - Double quote expand the content, so "$PATH" will show the values
            - Single quote dont expand the content, sp '$PATH' will show the string $PATH
        * Other env var is $LD_LIBRARY_PATH
* Get the id of a process
    * pgrep <process-name>
    * pgrep -o: id of the oldest process
    * pgrep -n: id of the newest process
    * ps aux list all process 
    * ps -ef
* Other commands
    * Lengh of string
        - length=${#var}
    * Print current shell
        - echo $SHELL
        - echo $0
    * Check if is super user
        - [ $UID = 0 ]: spaces are needed
* Modify bash promt string
    * To modify the name displayed in the terminal, like user@hostname
        - PS1="new-name" 
    * PS1 is prompt string
    * The pattern with expanded strings:
        - PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$
        - \u: current username
        - \h: hostname
        - \w: current working directory
* Example on how to export app configs to env variables
    * Considering an app with bin located in /opt/myapp/bin and lib in /opt/myapp/lib
        ```sh
            # Manually
            export PATH=/opt/myapp/bin:$PATH
            export LD_LIBRARY_PATH=/opt/myapp/lib;$LD_LIBRARY_PATH

            # Creating function in .bashrc
            # Take two positional arguments ($1 and $2)
            # -d check is the path in second argument exists
            # eval sets the first argument as the variable name, which is defined as NEW_PATH:$ENV_PATH
            # \$ used to scape special string $
            prepend() { [ -d "$2" ] && eval $1=\"$2':'\$$1\" && export $1; }
            # > prepend PATH /opt/myapp/bin
            # > prepend LD_LIBRARY_PATH /opt/myapp/lib

            # Creating function to avoid trailing :, in case env variable is empty in the first place
            prepend() { [ -d "$2" ] && eval $1=\"$2\$\{$1:+':'\$$1\}\" && export $1 ;}
        ```
* Parameter expansion
    * ${parameter:+expression}
        - Use when you need do check if parameter exists, so apply expression
        ```sh
            name="John"
            echo "${name:+Hello, $name}"
            # Output: Hello, John
        ```
    * ${value:-default_value}
        - Use to pass a default value in case primary one doesnt exists
        ```sh
            name=""
            echo "${name:-Guest}"
            # Output: Guest

            name="John"
            echo "${name:-Guest}"
            # Output: John
        ```
* Math operations
    * Numbers can be assigned for variables, but will stored as strings
    * Commands for integers
        - `let`:
            - command can be used to operate math calculations, withou need to pass $ when reference a variable
            ```sh
                let result=no1+no2
            ```
        * `[]`:
            ```sh
                result=$[ no1 + no2 ]
                result=$[ $no1 + 5 ]
            ```
        * `()`: can be used to, along with expr
            ```sh
                result=$(( no1 + 50 ))
            ```
    * bc
        * For advanced calculations and float operations
        * It´s not installed as default
        * bc accepts parameters like scale (for rounding), etc
            ```sh
                echo "scale=2;3/8" | bc
                # output: .37
            ```
    *  rr