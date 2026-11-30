% ΚΑΘΑΡΙΣΜΟΣ ΜΕΤΑΒΛΗΤΩΝ ΚΑΙ ΟΘΟΝΗΣ
clear; clc;

% ΟΡΙΣΜΟΣ ΔΥΟ ΣΗΜΑΤΩΝ ΙΔΙΟΥ ΜΗΚΟΥΣ
proto_sima = [2 -1 14 6 -4 -7 3 1 5 2];
deutero_sima = [1 4 2 5 8 -2 11 -3 2 0];

% ΔΗΜΙΟΥΡΓΙΑ ΑΞΟΝΑ ΔΕΙΓΜΑΤΩΝ ΞΕΚΙΝΩΝΤΑΣ ΑΠΟ ΤΟ ΜΗΔΕΝ
mikos_simatos = numel(proto_sima);
axonas_xronou = 0:(mikos_simatos - 1);

% ΕΥΡΕΣΗ ΜΕΓΙΣΤΩΝ ΤΙΜΩΝ ΜΕ ΤΑΞΙΝΟΜΗΣΗ ΑΝΤΙ ΤΗΣ ΣΥΝΑΡΤΗΣΗΣ ΜΕΓΙΣΤΟΥ
taksinomimeno_proto = sort(proto_sima);
taksinomimeno_deutero = sort(deutero_sima);
megisto_proto = taksinomimeno_proto(end);
megisto_deutero = taksinomimeno_deutero(end);

% ΕΜΦΑΝΙΣΗ ΜΕΓΙΣΤΩΝ ΤΙΜΩΝ ΣΤΗΝ ΚΟΝΣΟΛΑ
fprintf('Megisto x1: %g | Megisto x2: %g\n', megisto_proto, megisto_deutero);

% ΥΠΟΛΟΓΙΣΜΟΣ ΔΙΑΦΟΡΑΣ ΜΕ ΑΡΙΘΜΗΤΙΚΟ ΠΡΟΣΗΜΟ ΧΩΡΙΣ ΣΥΝΘΗΚΗ ΕΛΕΓΧΟΥ
prosimo_diaforas = 2 * (megisto_proto > megisto_deutero) - 1;
trito_sima = prosimo_diaforas * (proto_sima - deutero_sima);

% ΔΗΜΙΟΥΡΓΙΑ ΠΑΡΑΘΥΡΟΥ ΚΑΙ ΠΡΩΤΟΥ ΥΠΟΓΡΑΦΗΜΑΤΟΣ ΜΕ ΑΝΤΙΚΕΙΜΕΝΑ ΓΡΑΜΜΩΝ
parathyro_grafimatos = figure('Name', 'Askisi 1');
panw_ypografima = subplot(2, 1, 1, 'Parent', parathyro_grafimatos);

line(axonas_xronou, proto_sima, 'Parent', panw_ypografima, ...
    'Color', [0 0 0.85], 'Marker', 'o');
line(axonas_xronou, deutero_sima, 'Parent', panw_ypografima, ...
    'Color', [0.85 0.1 0.1], 'Marker', '*');

% ΡΥΘΜΙΣΗ ΠΛΕΓΜΑΤΟΣ ΠΛΑΙΣΙΟΥ ΚΑΙ ΥΠΟΜΝΗΜΑΤΟΣ
set(panw_ypografima, 'Box', 'on', 'XGrid', 'on', 'YGrid', 'on');
legend(panw_ypografima, 'x_1', 'x_2');

% ΑΠΕΙΚΟΝΙΣΗ ΤΡΙΤΟΥ ΣΗΜΑΤΟΣ ΣΤΟ ΔΕΥΤΕΡΟ ΥΠΟΓΡΑΦΗΜΑ
katw_ypografima = subplot(2, 1, 2, 'Parent', parathyro_grafimatos);
line(axonas_xronou, trito_sima, 'Parent', katw_ypografima, ...
    'Color', [0 0 0], 'Marker', 'o');

set(katw_ypografima, 'Box', 'on', 'XGrid', 'on', 'YGrid', 'on');
legend(katw_ypografima, 'x_3');