[gitsitezimstaller]: https://git.xtera.top/zimadmin/my-repo-11/raw/branch/main/scripts/zimstaller.sh "Tip: To open in a new tab use Ctrl+click"
    [gitsiten8nenv]: https://git.xtera.top/zimadmin/my-repo-11/raw/branch/main/scripts/n8n.env "Tip: To open in a new tab use Ctrl+click"

The following is an attempt to mimic **Docker Compose** installs on ZimaOS because it uses an **.env** and a **.yml** file for its installation.  

> [!TIP]
>#### **Installation Setup**  
>1. As a `root` user, execute existing **zimstaller** bash-script, with parameter `n8n`:
>    ```bash
>    bash /DATA/scripts/zimstaller.sh -immich
>    ```
>    The installer should start immediately!  
>    If an error occurs such as: `No such file or directory` is because **zimstaller.sh** not on the path or not in the machine at all. Correct the path or,
>    1. To get the installer on the machine execute the following: 
>       ```bash
>       SCRIPT_PATH="/DATA/scripts" && SCRIPT_URL="https://git.xtera.top/zimadmin/my-repo-11/raw/branch/main/scripts/zimstaller.sh"
>       ```
>    2. Then execute this, to copy [**Zimstaller** script from project repository↗](https://git.xtera.top/zimadmin/my-repo-11/raw/branch/main/scripts/zimstaller.sh "Tip: To open in a new tab use Ctrl+click") into the machine.
>    3. Also [Click here for n8n ↗ ][gitsiten8nenv], or [Clikc here↗ ][gitsitezimstaller] as well.
>       ```bash
>       curl -o ${SCRIPT_PATH}/zimstaller.sh -sfL "$SCRIPT_URL" && chmod +x ${SCRIPT_PATH}/zimstaller.sh
>       ```
>    4. The bash script **zimstaller.sh** should be ready for future reuse on the machine.
>    5. Try to execute again:
>       ```bash
>       bash ${SCRIPT_PATH}/zimstaller.sh -immich
>       ``` 
>    3. Then execute this, to copy [![image "open link"](link-external.png)](https://git.xtera.top/zimadmin/my-repo-11/raw/branch/main/scripts/zimstaller.sh) into the machine.  
>
>

🧐[**Techienote**](######):
The expected output of the installer is divide in three parts:


