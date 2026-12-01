local usuario = nil
local senha = nil

local arquivo = io.open("conta.txt", "r")

if arquivo then
    usuario = arquivo:read("*l")
    senha = arquivo:read("*l")
    arquivo:close()
end

local continuar = true

while continuar do
    print[[ ____                       _       _ 
/ ___|  ___  _   _ _ __ ___(_) __ _| |
\___ \ / _ \| | | | '__/ __| |/ _` | |
 ___) | (_) | |_| | | | (__| | (_| | |
|____/ \___/ \__,_|_|  \___|_|\__,_|_|
                                      ]]
    print("  Sua rede social open-source!")
    print()
    print("[1] - Fazer login")
    print("[2] - Criar conta")
    print("[3] - Sair")
    print()

    local escolhas_conta = io.read()

    if escolhas_conta == "1" then

        if usuario == nil then
            print()
            print("Você não possui nenhuma conta cadastrada")
        else
            print()
            os.execute("sleep 0.50")
            print("Bem vindo de volta!")
            print()

            io.write("Nome de usuário: ")
            local login_user = io.read()

            io.write("Senha: ")
            local login_pass = io.read()

            if login_user == "" or login_pass == "" then
                os.execute("sleep 0.75")
                print()
                print("Informações não preenchidas.")

            elseif login_user == usuario and login_pass == senha then
                continuar = false

                os.execute("sleep 0.75")
                print()
                print("Seja bem-vindo novamente ao Sourcial!")

                os.execute("clear")
                dofile("home.lua")

            else
                print()
                os.execute("sleep 0.75")
                print("Informações de login incorretas!")
                print()
            end
        end

    elseif escolhas_conta == "2" then
        os.execute("sleep 0.75")
        print()
        print("Para criar uma conta no Sourcial, é necessário completar as informações abaixo:")
        print()
        io.write("* Nome de usuário: ")
        local criar_user = io.read()

        io.write("* Senha: ")
        local criar_senha = io.read()

        io.write("* Confirme sua senha: ")
        local confirmar_senha = io.read()

        if criar_user == "" or criar_senha == "" or confirmar_senha == "" then
            print()
            os.execute("sleep 0.75")
            print("Informações não preenchidas.")

        elseif criar_senha ~= confirmar_senha then
            print()
            os.execute("sleep 0.75")
            print("As senhas não se coincidem, tente novamente.")

        else
            usuario = criar_user
            senha = criar_senha

            local arquivo = io.open("conta.txt", "w")

            if arquivo then
                arquivo:write(usuario, "\n", senha)
                arquivo:close()

                print()
                print("Tudo pronto!")
                os.execute("sleep 0.75")
                print("Faça login com sua nova conta agora.")
                print()
            else
                print()
                print("Não foi possível salvar sua conta.")
            end
        end

    elseif escolhas_conta == "3" then
        continuar = false
        print()
        print("Até mais!")

    else
        print()
        print("Opção não existente.")
        print()
    end
end
