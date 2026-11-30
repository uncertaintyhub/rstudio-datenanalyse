# HINWEISE (R-Studio):
# - Zeilen mit STRG+Enter ausführen
# - Variablen müssen vorher definiert worden sein
# - falls andere Dateien relativ zur R-Datei geladen/gespeichert werden sollen, dann Arbeitspfad setzen:
# - - Rechtsklick auf Tab oben "ds2.r": Set Working Directory
# - - alternativ: beliebigen Pfad setzen (Pfad/Ordner muss existieren)
# - - zum Beispiel: setwd("W:/ds")

# Datensatz einlesen
kg <- read.table(file="./koerpergroesse.txt",
                 stringsAsFactors=TRUE)

# Sie können alternativ die Datei auch in Ihr working directory kopieren
# Dann genügt der relative Pfad (wir befinden uns im working directory, s.o.)
# kg <- read.table(file="./koerpergroesse.txt", stringsAsFactors=TRUE)


# Objektart anzeigen
class(kg)
# gesamten Datensatz anzeigen
kg
# nur den Anfang (Kopf) des Datensatzes anzeigen
head(kg)
head(kg, 10)

#
# Neue R Befehle kennenlernen
#

# Zugriff auf Spalte
kg$groesse

# Datensatz dem Suchpfad hinzufügen
attach(kg)

# Direkter Zugriff statt kg$groesse
groesse
# detach(kg) # kg aus dem Suchpfad nehmen

#
# Boxplot
#

# einfacher Boxplot
boxplot(groesse)
# gekerbter Boxplot: ungefähres 95%-Konfidenzintervall für Median
boxplot(groesse, notch=TRUE)

# parallele Boxplots nach Geschlecht
boxplot(groesse~geschlecht)
# Kerben: visueller Hinweis ob Mediane evtl. signifikant unterschiedlich (ist noch kein Test)
boxplot(groesse~geschlecht, notch=TRUE)

# parallele Boxplots nach Geschlecht, koloriert und beschriftet
boxplot(groesse~geschlecht, col="gray",
        xlab="Geschlecht", ylab="Körpergroesse")
# parallele Boxplots nach Studiengang,  koloriert und beschriftet
boxplot(groesse~stg, col="green",
        xlab="Studiengang", ylab="Körpergroesse")

#
# Punktdiagramm
#

# einfaches Punktdiagramm
stripchart(groesse)
# gestapeltes Punktdiagramm
stripchart(groesse, method="stack")
# verzittertes Punktdiagramm
stripchart(groesse, method="jitter")
# gestapelte Punktdiagramme, parallel nach Geschlecht
stripchart(groesse~geschlecht, method="stack",
           xlab="Körpergroesse", ylab="Geschlecht", vertical=TRUE)


# 
# Balkendiagramm
#

# Balkendiagramm der Häufigkeiten weiblicher und männlicher Studierender
barplot(table(geschlecht))
table(geschlecht)
# Balkendiagramm der Häufigkeiten weiblicher und männlicher Studierender
# mit einer Körpergröße größer als 170 cm (Two-way table)
barplot(table(groesse>170, geschlecht))
table(groesse>170, geschlecht)
# gestapeltes Balkendiagramm der Häufigkeiten
# weiblicher und männlicher Studierender nach Studiengang
barplot(table(geschlecht, stg))
table(geschlecht, stg)


#
# Mosaikplot
#

# Mosaikplot für die Merkmale Studiengang und Geschlecht
mosaicplot(table(stg, geschlecht), main="Mosaikplot")
table(stg, geschlecht)


#
# Histogramm
#

# Histogramm der Körpergröße für alle Studierende
hist(groesse, col="green", xlab="Körpergroesse [cm]",
     ylab="absolute Häufigkeit", main="Gesamt")
# Histogramm der Körpergröße für die weiblichen Studierenden
hist(groesse[geschlecht=="w"], col="pink", xlab="Körpergroesse [cm]",
     ylab="absolute Häufigkeit", main="Weibliche Studierende")
# Histogramm der Körpergröße für die männlichen Studierenden
hist(groesse[geschlecht=="m"], col="lightblue", xlab="Körpergroesse [cm]",
     ylab="absolute Häufigkeit", main="Männliche Studierende")




# TODO: ... Lösen Sie AUFGABE 2  ...


### Auswahl der Einführungsbefehle, vollständige Beispiele siehe Aufgabenblatt

sin(pi)           # Argument im Bogenmaß angeben
cos(pi)
a <- c(17,1,3,9)
sort(a)           # Sortierung
?sort
sort(a, decreasing=TRUE)
sample(a)         # zufällige Ziehung von Elementen
?sample
sample(a, size=4)


## Zufallszahlen

# Zufallszahlenstrom fixieren (Reproduzierbarkeit)
set.seed(42)
# Gleichverteilung auf dem Intervall [0,1]
runif(n=10)
# Normalverteilung mit den Parametern mean und sd
rnorm(n=20, mean=5, sd=2)
# Standard-Normalverteilung (mean=0, sd=1)
rnorm(n=20)
# Poissonverteilung mit dem Parameter lambda
rpois(n=20, lambda=5)
# Exponentialverteilung mit dem Parameter rate
rexp(n=20, rate=5)
# ...

x <- runif(100)
min(x)       # Minimum
max(x)       # Maximum
mean(x)      # Mittelwert
median(x)    # Median
var(x)       # Streuung
summary(x)   # Übersicht


# TODO: ... Lösen Sie AUFGABE 3 und 4 ...


## ...

## Plot Befehl

x <- 1:10
plot(x, x^2)             # Streudiagramm
plot(x, x^2, type="l")   # "l" steht für "line"
# Ein paar optionale Argumente...
plot(x, x^2, pch=18, cex=1, col="red", main="Test",
     xlab="x", ylab="x^2", xlim=c(0,10), ylim=c(0,100) )
?par                     # Erläuterungen zu den Parametern
plot(x, x^2)
points(x, 0.1*x^2, col=2)
lines(x, 0.5*x^2, col="green")


# TODO: ... Lösen Sie AUFGABE 5 ...

## ...

## Funktionen

f <- function(x) x^2
f_ergebnis <- f(3)
my_function <- function(x, y) {
  a <-  x^2 + y^2 + f(3)
  return(a)
}
my_function(3, 3)


# TODO: ... Lösen Sie AUFGABE 6 ...



## Speicherverwaltung

a <- 1:3
save(a, file="./a.Rdata") # alternativ: absoluter Pfad,
# z.B. W:/ds/a.Rdata
remove(a)                 # Löschen des Objektes a
objects()                 # Anzeigen aller Objekte
load(file="./a.Rdata")
objects()


## Schleifen

for(i in 7:9) {
  print(i)
}
x <- 0
while(x < 3){
  print(x); x <- x+1
}


## Logische Verzweigung

x <- sample(1:10, size=1)
if(x < 5) {
  print("Yeah!")
} else {
  print("Oh, noo!")
}
print(x)
