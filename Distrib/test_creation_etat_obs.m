clear all;close all;

% Test de la fonction creation_etat_obs
%---------------------------------------

F=  % A compléter
C=  % A compléter        
x1= % A compléter (x1 est le vecteur d'état initial (à l'instant n=1))
T=100;          % nombre total d'instants (correspondant au nombre d'observations)

    % Cas n°1 : faible bruit système et faible bruit de mesure
RSB_etat=50;    % en dB
sigma_u2=   % A compléter
sigma_u1=   % A compléter
Ru=         % A compléter
RSB_mesure=50;  % en dB
sigma_w=    % A compléter
Rw=         % A compléter
[x_list,y_list]=creation_etat_obs(F,C,Ru,Rw,x1,T);
n=[1:T];
figure;
subplot(211);plot(n,x_list(1,:),'k',n,y_list,'g');legend('position vraie','position observée');
xlabel('temps en secondes');ylabel('position en mètres');
title('Faible bruit système et faible bruit de mesure');
subplot(212);plot(n,x_list(2,:),'k');legend('vitesse vraie');
xlabel('temps en secondes');ylabel('vitesse en m/s');


    % Cas n°2 : faible bruit système et fort bruit de mesure
RSB_etat=50;    % en dB
sigma_u2=   % A compléter
sigma_u1=   % A compléter
Ru=         % A compléter
RSB_mesure=-5;  % en dB
sigma_w=    % A compléter
Rw=         % A compléter
[x_list,y_list]=creation_etat_obs(F,C,Ru,Rw,x1,T);
n=[1:T];
figure;
subplot(211);plot(n,x_list(1,:),'k',n,y_list,'g');legend('position vraie','position observée');
xlabel('temps en secondes');ylabel('position en mètres');
title('Faible bruit système et fort bruit de mesure');
subplot(212);plot(n,x_list(2,:),'k');legend('vitesse vraie');
xlabel('temps en secondes');ylabel('vitesse en m/s');


    % Cas n°3 : fort bruit système et faible bruit de mesure
RSB_etat=25;    % en dB
sigma_u2=   % A compléter
sigma_u1=   % A compléter
Ru=         % A compléter
RSB_mesure=40;  % en dB
sigma_w=    % A compléter
Rw=         % A compléter
[x_list,y_list]=creation_etat_obs(F,C,Ru,Rw,x1,T);
n=[1:T];
figure;
subplot(211);plot(n,x_list(1,:),'k',n,y_list,'g');legend('position vraie','position observée');
xlabel('temps en secondes');ylabel('position en mètres');
title('Fort bruit système et faible bruit de mesure');
subplot(212);plot(n,x_list(2,:),'k');legend('vitesse vraie');
xlabel('temps en secondes');ylabel('vitesse en m/s');

