
local usuario = nil
local senha = nil

local continuar = true

while continuar do
print("Bem-vindo ao Sourcial")
print("  Sua rede social open-source!")
print()
print("[1] - Fazer login")
print("[2] - Criar conta")
print("[3] - Sair")
print()

local escolhas_conta = io.read()

if escolhas_conta == "1" then
    print()
    print("Bem vindo de volta!")
    print()

    io.write("Nome de usuário: ")
    local login_user = io.read()

    io.write("Senha: ")
    local login_pass = io.read()

    if login_user == "" or login_pass == "" then
        print()
        print("Campos não preenchidos.")

    elseif usuario == nil then
        print()
        print("Nenhuma conta cadastrada.")

    elseif login_user == usuario and login_pass == senha then
        continuar = false

        print()  
        print("Seja bem-vindo novamente ao Sourcial!")
        
        dofile("home.lua")
        
    else
        print()
        print("Informações de login incorretas!")
        print()
    end

elseif escolhas_conta == "2" then
    print()
    print("Para criar uma conta no Sourcial, é necessário completar as informações abaixo:")
    print()
    io.write("* Nome de usuário: ")
    local criar_user = io.read()

    io.write("Email: ")
    local criar_email = io.read()

    io.write("Telefone: ")
    local criar_telefone = io.read()

    io.write("* Senha: ")
    local criar_senha = io.read()

    io.write("* Confirme sua senha: ")
    local confirmar_senha = io.read()

    if criar_user == "" or criar_senha == "" or confirmar_senha == "" then
        print()
        print("Existem campos ainda não preenchidos.")

    elseif criar_senha ~= confirmar_senha then
        print()
        print("As senhas não se coincidem, tente novamente")

    else
        usuario = criar_user
        senha = criar_senha

        print()
        print("Tudo pronto!")
        os.execute("sleep 0.75")
        print("Bem-vindo ao Sourcial")
    end

elseif escolhas_conta == "3" then
    continuar = false
    print()
    print("Até mais!!")

else
    print()
    print("Opção não existente.")
    print()
end
end
