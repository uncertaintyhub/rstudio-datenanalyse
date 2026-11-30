# Arbeiten mit R
# getwd()
# setwd("W:/DS") # kein backslash, Groß/Kleinschreibung
# Rechtsklick auf Datei-Tab oben in R-Studio: Set Working Directory

# R als Taschenrechner
1+1     # Addieren
2*3     # Multiplizieren
6/3     # Dividieren
3^2     # Potenzieren
3**2    # Geht das auch?
(1+2)*3 # Klammern setzen
1.3*2   # Der Punkt fungiert als Dezimalzeichen
pi      # Die Konstante
pi/4    # Rechnen mit der Konstanten

# Variablen erstellen
a <- 2*3  # Eine Variable a anlegen und einen Wert zuweisen
a         # Den Wert der Variable a anzeigen lassen.
a^2       # Mit der Variable rechnen ...
b <- a^2  # ... und das Ergebnis einer weiteren
          # Variable zuweisen
B <- 0    # noch eine Variable
b
B


# Funktionen verwenden
log(2.7182818)  # Der natürliche Logarithmus
log(16,2)       # Der Logarithmus von 16 zur Basis 2
objects()       # Alle vorhandenen Variablen und Objekte
                # werden angezeigt

# Hilfe
a <- c(17,1,3,9)
length(a)               # Anzahl der Elemente
?length                 # Hilfe zu einer Funktion aufrufen
help.search("length")   # Funktion zu einem Stichwort suchen

# Arbeiten mit Vektoren
a <- c(17,1,3,9)
a
a[2]          # Zugriff auf ein einzelnes Elemente
a[c(1,3)]     # Zugriff auf mehrere Elemente
a[-2]         # Ein Element weglassen
a[2] <- 2     # Ersetzen eines Elementes
a
which.max(a)  # Was macht das?

# Notationen und Platzhalter
2.3*10^9   # Eingabe als Gleitkommazahl (auch: 2.3e9)
1/0        # Inf = Infinity (unendlich)
0/0        # NaN = Not a Number:
x <- c(1,2,3)
x[4]       # NA = Not Available:

# Zeichen und Kategorien
x <- "Hallo"                     # Zeichenfolge
x
y <- factor(c("C","A","C","B")) # Zeichen als Kategorien
y                               # levels(y) zeigt die Kategorien an
z <- factor(c(1,1,2))           # Zahlen als Kategorien
z


# Objektarten
class(1.7)   # "numeric" = Zahl
class(x)     # "character" = Zeichen bzw. Zeichenfolge
class(y)     # "factor" = Kategorien
class(z)

# Datenmatrix
g <- data.frame(Studiengang=c("BUS","BNAT","BGM"),
                Anzahl=c(75,11,62))
g
class(g)    # "data.frame" = Datenmatrix
names(g)    # Die Merkmalsnamen in g
g[,2]       # 2. Spalte
g[3,]       # 3. Zeile
g[3,2]      # Element in der 3. Zeile und 2. Spalte
g[c(2,3),]  # 2. und 3. Zeile
g$Anzahl    # Zugriff auf das Merkmal Anzahl
g$Anzahl[1] # Zugriff auf das erste Element des Merkmals Anzahl

# Nachträgliche Erweiterungen einer Datenmatrix
g <- rbind(g, c("GTB",26))          # Hinzufügen einer Zeile, d.h.
g                                   # eines statistischen Individuums
g <- cbind(g, Semester=c(3,1,3,5))  # Hinzufügen einer Spalte, d.h.
g                                   # eines weiteren Merkmales
g <- rbind(g, c("BGÖK",57,3))       # Noch eine Zeile ...

# Kategorien in Datenmatrizen
h <- data.frame(Studiengang=factor(c("MCH","MCH","BUS")),
                Anzahl=c(5,2,9),
                Semester=c(1,3,3))
h$Studiengang                  # Levels: BUS MCH
h <- rbind(h, c("BGÖK",57,3))  # Warnung: ungültiges Faktorniveau, NA erzeugt
                               # [BGÖK nicht in Levels (Studiengang) enthalten]
