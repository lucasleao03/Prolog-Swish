/*Reunião de Condomínio Problema de Lógica
Cinco moradores estão lado a lado participando de uma reunião de condomínio. Cada um está
reclamando de algo. Use a lógica para descobrir o número do apartamento, a reclamação e as
outras características de cada um dos moradores do prédio.*/

resolve(R) :-
    R = reuniao(_,_,_,_,_),
    
    /*O Comerciante está ao lado do morador que está cobrando mais Manutenção no condomínio*/
    esta_ao_lado(A,B,R),
    profissao(A,comerciante),
    reclamacao(B,manutencao),
    
    /*O morador de Verde está reclamando da Limpeza do prédio.*/
    algum_morador(C,R),
    camiseta(C,verde),
    reclamacao(C,limpeza),
    
    /*O Joalheiro está exatamente à esquerda do condômino de 45 anos.*/
    profissao(D,joalheiro),
    exatamente_a_esquerda(D,E,R),
    idade(E,45),
    
    /*César está exatamente à esquerda de quem está reclamando de Barulho.*/
    nome(F,cesar),
    exatamente_a_esquerda(F,G,R),
    reclamacao(G,barulho),
    
    /*O Farmacêutico mora no apartamento 94.*/
    algum_morador(H,R),
    profissao(H,farmaceutico),
    apartamento(H,94),
    
    %O homem de Verde está em algum lugar entre o homem de 35 anos e o homem de Vermelho, 
    %nessa ordem
    camiseta(J,verde),
    em_algum_lugar_entre(J,K,L,R),
    idade(K,35),
    camiseta(L,vermelho),
    
    %O Arquiteto está ao lado do condômino que reclama do Barulho no prédio.
    profissao(M,arquiteto),
    esta_ao_lado(M,N,R),
    reclamacao(N,barulho),
    
    %Antônio está na quinta posição.
    nome(O,antonio),
    quinta_posicao(O,R),
    
    %O Comerciante está ao lado do homem mais velho.
    profissao(P,comerciante),
    esta_ao_lado(P,Q,R),
    idade(Q,50),
    
    /*O morador de Branco está exatamente à direita do morador que reclama da Manutenção.*/
    camiseta(S,branco),    
    exatamente_a_direita(S,T,R),
    reclamacao(T,manutencao),
    
    /*O Joalheiro tem 40 anos.*/
    algum_morador(U,R),
    profissao(U,joalheiro),
    idade(U,40),
    
    /*O condômino de camiseta Azul está ao lado do morador do apartamento 61.*/
    camiseta(V,azul),
    esta_ao_lado(V,W,R),
    apartamento(W,61),
    
    /*O Arquiteto está exatamente à direita de quem está reclamando da Garagem.*/
    profissao(X,arquiteto),
    exatamente_a_direita(X,Y,R),
    reclamacao(Y,garagem),
    
    /*Em uma das pontas está o morador do apartamento 123.*/
    uma_das_pontas(Z,R),
    apartamento(Z,123),
    
    /*Juan está exatamente à direita do Joalheiro.*/
    nome(A1,juan),
    exatamente_a_direita(A1,A2,R),
    profissao(A2,joalheiro),
    
    /*O morador de Azul está exatamente à esquerda de quem está reclamando da Manutenção.*/
    camiseta(A3,azul),
    exatamente_a_esquerda(A3,A4,R),
    reclamacao(A4,manutencao),
    
    /*O condômino do apartamento 32 está exatamente à esquerda do Comerciante.*/
    apartamento(A5,32),
    exatamente_a_esquerda(A5,A6,R),
    profissao(A6,comerciante),
    
    /*O homem mais novo está em algum lugar à direita do morador de Azul.*/
    idade(A7,30),
    em_algum_lugar_a_direita(A7,A8,R),
    camiseta(A8,azul),
    
    /*Vicente está em algum lugar entre o Rodolfo e o Juan, nessa ordem.*/
    nome(A9,vicente),
    em_algum_lugar_entre(A9,B1,B2,R),
    nome(B1,rodolfo),
    nome(B2,juan),
    
    /*O condômino mais velho está exatamente à esquerda do Farmacêutico.*/
    idade(B3,50),
    exatamente_a_esquerda(B3,B4,R),
    profissao(B4,farmaceutico),
    
   
    
     /*fechamento*/
    algum_morador(C6,R),
    camiseta(C6,amarela),
    algum_morador(C8,R),
    apartamento(C8,15),
    algum_morador(C9,R),
    reclamacao(C9,seguranca),
    algum_morador(D2,R),
    profissao(D2,produtor).
    
   

camiseta(condomino(C,_,_,_,_,_),C).
nome(condomino(_,N,_,_,_,_),N).
apartamento(condomino(_,_,A,_,_,_),A).
reclamacao(condomino(_,_,_,R,_,_),R).
idade(condomino(_,_,_,_,I,_),I).
profissao(condomino(_,_,_,_,_,P),P).

algum_morador(X, reuniao(X,_,_,_,_)).
algum_morador(X, reuniao(_,X,_,_,_)).
algum_morador(X, reuniao(_,_,X,_,_)).
algum_morador(X, reuniao(_,_,_,X,_)).
algum_morador(X, reuniao(_,_,_,_,X)).

esta_ao_lado(X,Y,reuniao(X,Y,_,_,_)).
esta_ao_lado(X,Y,reuniao(Y,X,_,_,_)).
esta_ao_lado(X,Y,reuniao(_,X,Y,_,_)).
esta_ao_lado(X,Y,reuniao(_,Y,X,_,_)).
esta_ao_lado(X,Y,reuniao(_,_,X,Y,_)).
esta_ao_lado(X,Y,reuniao(_,_,Y,X,_)).
esta_ao_lado(X,Y,reuniao(_,_,_,X,Y)).
esta_ao_lado(X,Y,reuniao(_,_,_,Y,X)).

exatamente_a_esquerda(X,Y,reuniao(X,Y,_,_,_)).
exatamente_a_esquerda(X,Y,reuniao(_,X,Y,_,_)).
exatamente_a_esquerda(X,Y,reuniao(_,_,X,Y,_)).
exatamente_a_esquerda(X,Y,reuniao(_,_,_,X,Y)).

exatamente_a_direita(X,Y,R) :-
    exatamente_a_esquerda(Y,X,R).

em_algum_lugar_entre(M,N,O,reuniao(N,M,O,_,_)).
em_algum_lugar_entre(M,N,O,reuniao(N,M,_,O,_)).
em_algum_lugar_entre(M,N,O,reuniao(N,M,_,_,O)).
em_algum_lugar_entre(M,N,O,reuniao(N,_,M,O,_)).
em_algum_lugar_entre(M,N,O,reuniao(N,_,M,_,O)).
em_algum_lugar_entre(M,N,O,reuniao(N,_,_,M,O)).
em_algum_lugar_entre(M,N,O,reuniao(_,N,M,O,_)).
em_algum_lugar_entre(M,N,O,reuniao(_,N,M,_,O)).
em_algum_lugar_entre(M,N,O,reuniao(_,N,_,M,O)).
em_algum_lugar_entre(M,N,O,reuniao(_,_,N,M,O)).



quinta_posicao(X,reuniao(_,_,_,_,X)).

uma_das_pontas(X,reuniao(X,_,_,_,_)).
uma_das_pontas(X,reuniao(_,_,_,_,X)).

em_algum_lugar_a_direita(M,N,reuniao(N,M,_,_,_)).
em_algum_lugar_a_direita(M,N,reuniao(N,_,M,_,_)).
em_algum_lugar_a_direita(M,N,reuniao(N,_,_,M,_)).
em_algum_lugar_a_direita(M,N,reuniao(N,_,_,_,M)).
em_algum_lugar_a_direita(M,N,reuniao(_,N,M,_,_)).
em_algum_lugar_a_direita(M,N,reuniao(_,N,_,M,_)).
em_algum_lugar_a_direita(M,N,reuniao(_,N,_,_,M)).
em_algum_lugar_a_direita(M,N,reuniao(_,_,N,M,_)).
em_algum_lugar_a_direita(M,N,reuniao(_,_,N,_,M)).
em_algum_lugar_a_direita(M,N,reuniao(_,_,_,N,M)).









    








    
    

    
    
    
    
    
    
    