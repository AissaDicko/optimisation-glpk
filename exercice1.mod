
/* Déclaration des paramètres */
param n;                  # nombre de produits
set I := 1..n;            # ensemble des indices de produits

param u{I};               # bénéfice par produit
param M{I};               # temps de mise en forme (minutes)
param S{I};               # temps de soudure (minutes)
param T{I};               # quantité de tubes nécessaire (kilos)

param Mmax;               # capacité mise en forme
param Smax;               # capacité soudure
param Tmax;               # stock tubes

/* Variables de décision */
var x{I} >= 0;            # nombre de produits à fabriquer

/* Fonction objectif */
maximize benef: sum{i in I} u[i] * x[i];

/* Contraintes */
s.t. mise_en_forme: sum{i in I} M[i] * x[i] <= Mmax;
s.t. soudure: sum{i in I} S[i] * x[i] <= Smax;
s.t. tubes: sum{i in I} T[i] * x[i] <= Tmax;

end;
Overwriting exercice1.mod
