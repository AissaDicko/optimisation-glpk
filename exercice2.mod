
# Nombre de produits et employés
param n;          # nombre d’escaliers
param m;          # nombre d’employés

set I := 1..n;    # escaliers
set J := 1..m;    # employés

# Prix de vente
param p{I};

# Temps requis pour chaque escalier et employé
param T{J,I};

# Temps disponible par employé
param Tmax{J};

# Variables de décision
var x{I} >= 0;

# Fonction objectif : chiffre d’affaires total
maximize CA: sum{i in I} p[i]*x[i];

# Contraintes : temps disponible des employés
s.t. temps{j in J}: sum{i in I} T[j,i]*x[i] <= Tmax[j];

end;
Overwriting exercice2.mod
