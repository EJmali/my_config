from os import sys, system

""" 
    La posicion de los elementos en las listas APPS y COMMANDS
    es importante a cada elemento se le asocia una id correspondiente
    en cada lista lo que las asocia en ese aspecto
"""
APPS = [
    "vim ",
    "tmux",
    "bash",
]
COMMANDS = [
    "mv vimrc $HOME/.vimrc",
    "mv tmux.conf $HOME/.tmux.conf",
    "mv bashrc $HOME/.bashrc",
]
seleccionados = []

def ui():
    print (" Configuracion Automatica para CLI")
    print (" Indique las apps que desea configurar escribiendo el id correspondiente")
    print (" luego utiliza aplicar para aplicar la configuracion")
    print(" ==========APPS=========")
    for i in range(len(APPS)):
        id = i+1
        print(f"  {id}={APPS[i]}", end=' ')
        if (id in seleccionados): print("[+]")
        else: print("[-]")
    print("  0=salir.")
def isNum(chars):
    try: chars = int(chars)
    except: pass
    if (type(chars) == int): return True
    return False
def aplicar():
    print()
    for r in seleccionados:
        id = r-1
        print(f"configurando {APPS[id]}...")
        print(f"aplicando: {COMMANDS[id]}")
        system(f"echo comando aplicado") # Aqui va COMMAND[id]

def optionHandler():
    opc = str(input("  opcion(1,2,3): ")) + " "
    oldPos = 0
    if ("," in opc):
        for i in range(len(opc)):
            if (opc[i] == ',' or opc[i] == ' '):
                o = (opc[oldPos:i])
                if (isNum(o)):
                    if (int(o) in seleccionados): seleccionados.remove(int(o))
                    else: seleccionados.append(int(o))
                oldPos = i+1
    elif (opc == '0 '): sys.exit()
    elif (opc == 'aplicar '): aplicar()

def main():
    while (True):
        ui()
        optionHandler()

main()
