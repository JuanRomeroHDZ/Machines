# Information Gathering
Podemos utilizar ***rustscan*** para realizar el escaneo de puertos de manera más rápida. Una vez que obtenemos los puertos podemos utilizar ***nmap***.
Utilizamos el comando:
```bash
sudo nmap -p21 -sCV -Pn -n --min-rate=10000 [TARGET]
```


Con eso obtenemos información importante, como que permite el logeo del usuario ***anonymous*** sin contraseña.

