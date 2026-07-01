
% Wat is een fruit
fruit(appel).
fruit(peer).


add(A,B, Result) :- 
   C = A + B,
   Result = C.

% verb(m(love,pres)) --> [amat].
% adj_nom(m(good,_)) --> [bona].
% adj_acc(m(poor,_)) --> [parvum].
% adj_nom([]) --> [].
% adj_acc([]) --> [].
% noun_nom(m(girl,sg)) --> [puella].
% noun_acc(m(boy,sg)) --> [puerum].

% ls0([subj([A1,N1]),pred(V),obj([A2,N2])]) --> noun_nom(N1),adj_nom(A1),noun_acc(N2),adj_acc(A2),verb(V).

suite(FD,LW,BD,BW):-
    lounge(FD,LW,BD),
    bedroom(BD,BW).

lounge(FD,BD,LW) :-
    opposite(FD,LW),
    adjecent(FD,BD).

bedroom(BD,BW):-
    adjecent(BD,BW),
    BW = east.

likes(A,B).

who_likes(A,B) :-
    likes(A,B),
    A = john,
    B = jane.

loves(vincent,mia).
loves(marsellus,mia).
loves(pumpkin,honey_bunny).
loves(honey_bunny,pumpkin).

jealous(X,Y):- loves(X,Z), loves(Y,Z).


house_elf(dobby).
witch(hermione).
witch('McGonagall').
witch(rita_skeeter).
magic(X):- house_elf(X).
magic(X):- wizard(X).
magic(X):- witch(X).
