% ΚΑΘΑΡΙΣΜΟΣ ΜΕΤΑΒΛΗΤΩΝ ΚΑΙ ΟΘΟΝΗΣ
clear; clc;

% ΟΡΙΣΜΟΣ ΟΝΟΜΑΤΟΣ ΑΡΧΕΙΟΥ ΚΑΙ ΕΛΕΓΧΟΣ ΥΠΑΡΞΗΣ ΣΤΟΝ ΤΡΕΧΟΝΤΑ ΦΑΚΕΛΟ
onoma_arxeiou = 'ecg.txt';
if exist(onoma_arxeiou, 'file') ~= 2
    error('To arxeio ecg.txt den brethike ston trexonta fakelo.');
end

% ΑΝΑΓΝΩΣΗ ΤΟΥ ΗΛΕΚΤΡΟΚΑΡΔΙΟΓΡΑΦΗΜΑΤΟΣ ΑΠΟ ΤΟΝ ΔΙΣΚΟ
arxiko_kardiografima = sread(onoma_arxeiou);

% ΑΠΕΙΚΟΝΙΣΗ ΤΟΥ ΑΡΧΙΚΟΥ ΣΗΜΑΤΟΣ ΣΤΟ ΠΡΩΤΟ ΠΑΡΑΘΥΡΟ
parathyro_proto = figure('Name', 'Arxiko Sima');
axones_protoi = axes('Parent', parathyro_proto);
plot(axones_protoi, arxiko_kardiografima, 'Color', [0 0 0.8]);
set(axones_protoi, 'XGrid', 'on', 'YGrid', 'on');

% ΔΗΜΙΟΥΡΓΙΑ ΕΝΙΣΧΥΜΕΝΟΥ ΣΗΜΑΤΟΣ ΜΕ ΕΦΑΡΜΟΓΗ ΑΝΩΝΥΜΗΣ ΣΥΝΑΡΤΗΣΗΣ ΣΕ ΚΑΘΕ ΔΕΙΓΜΑ
syntelestis_enisxisis = 3;
enisximeno_kardiografima = arrayfun(@(deigma) deigma * syntelestis_enisxisis, arxiko_kardiografima);

% ΚΟΙΝΗ ΑΠΕΙΚΟΝΙΣΗ ΤΩΝ ΔΥΟ ΣΗΜΑΤΩΝ ΣΕ ΔΕΥΤΕΡΟ ΠΑΡΑΘΥΡΟ ΜΕ ΔΙΑΤΗΡΗΣΗ ΓΡΑΦΗΜΑΤΟΣ
parathyro_deutero = figure('Name', 'Sygkrisi Enisxisis');
axones_deuteroi = axes('Parent', parathyro_deutero);
plot(axones_deuteroi, arxiko_kardiografima, 'Color', [0 0 0.8]);
hold(axones_deuteroi, 'on');
plot(axones_deuteroi, enisximeno_kardiografima, 'Color', [0.85 0.1 0.1]);
hold(axones_deuteroi, 'off');

% ΠΡΟΣΘΗΚΗ ΠΛΕΓΜΑΤΟΣ ΤΙΤΛΟΥ ΕΤΙΚΕΤΩΝ ΚΑΙ ΥΠΟΜΝΗΜΑΤΟΣ
set(axones_deuteroi, 'XGrid', 'on', 'YGrid', 'on');
title(axones_deuteroi, 'Simulated ECG');
xlabel(axones_deuteroi, 'Time');
ylabel(axones_deuteroi, 'Amplitude');
legend(axones_deuteroi, 'Original', 'Amplified');