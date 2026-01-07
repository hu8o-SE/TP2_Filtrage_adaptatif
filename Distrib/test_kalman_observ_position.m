clear all;close all;

% Test de la fonction filtre_kalman quand seule la position est observée
%------------------------------------------------------------------------

F=  % A compléter
C=  % A compléter        
x1= % A compléter (x1 est le vecteur d'état initial (à l'instant n=1))
T=100;          % nombre total d'instants (correspondant au nombre d'observations)

% Initialisations de l'algorithme
x_prio_1=x1;
P_prio_1=10*eye(2);

RSB_etat=       % A compléter
sigma_u2=       % A compléter
sigma_u1=       % A compléter
Ru=             % A compléter
RSB_mesure=     % A compléter
sigma_w=        % A compléter
Rw=             % A compléter
[x_list,y_list]=creation_etat_obs(F,C,Ru,Rw,x1,T);
[x_prio_list,P_prio_list,G_list,x_post_list,P_post_list]=filtre_kalman(x_prio_1,P_prio_1,y_list,F,C,Ru,Rw);
x_prio_list=x_prio_list(:,1:T);
P_prio_list=P_prio_list(:,:,1:T);
n=[1:T];
figure;
subplot(211);plot(n,x_list(1,:),'k+',n,y_list,'g*',n,x_prio_list(1,:),'bo',n,x_post_list(1,:),'rx');legend('position vraie','position observée','estimée a priori','estimée a posteriori');
xlabel('temps en secondes');ylabel('position en mètres');
subplot(212);plot(n,x_list(2,:),'k+',n,x_prio_list(2,:),'bo',n,x_post_list(2,:),'rx');legend('vitesse vraie','estimée a priori','estimée a posteriori');
xlabel('temps en secondes');ylabel('vitesse en m/s');
figure;
subplot(211);plot(n,x_list(1,:)-y_list,'g*',n,x_list(1,:)-x_prio_list(1,:),'bo',n,x_list(1,:)-x_post_list(1,:),'rx');legend('bruit de mesure sur position','erreur de position a priori','erreur de position a posteriori');
xlabel('temps en secondes');ylabel('distance en mètres');
subplot(212);plot(n,x_list(2,:)-x_prio_list(2,:),'bo',n,x_list(2,:)-x_post_list(2,:),'rx');legend('erreur de vitesse a priori','erreur de vitesse a posteriori');
xlabel('temps en secondes');ylabel('vitesse en m/s');
P_prio_11=P_prio_list(1,1,:);
P_prio_22=P_prio_list(2,2,:);
P_post_11=P_post_list(1,1,:);
P_post_22=P_post_list(2,2,:);
figure;
subplot(211);plot(n,P_prio_11(:),'b',n,P_post_11(:),'r');legend('covariance a priori(1,1)','covariance a posteriori(1,1)');xlabel('temps en secondes');
subplot(212);plot(n,P_prio_22(:),'b',n,P_post_22(:),'r');legend('covariance a priori(2,2)','covariance a posteriori(2,2)');xlabel('temps en secondes');

figure; % Tracé des estimées et des ellipses de confiance associées
% A compléter...

% Question bonus : évaluation de la matrice de covariance asymptotique de l'erreur d'estimation a priori P_prio_asymptot=[Pprio11_asymptot Pprio12_asymptot;Pprio21_asymptot Pprio22_asymptot]
% A compléter...

