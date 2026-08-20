clear, close all;

a = ['heart   ';'lung    ';'liver   ';'kidney  ';'pancreas'];

c = {'heart','lung','liver','kidney','pancreas'};

a(2,:) = 'brain   ';

c{2} = 'brain';

a

c
whos