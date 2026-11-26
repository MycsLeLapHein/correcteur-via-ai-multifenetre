' Lance correcteur.py sans fenêtre (le .py doit être dans le même dossier que ce fichier)
Set fso = CreateObject("Scripting.FileSystemObject")
dossier = fso.GetParentFolderName(WScript.ScriptFullName)
CreateObject("WScript.Shell").Run "pythonw """ & dossier & "\correcteur.py""", 0, False
