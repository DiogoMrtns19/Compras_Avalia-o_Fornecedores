USE ComprasFornecedores;
GO

INSERT INTO Fornecedor (nome, nif, morada, telefone, email)
VALUES
('TecnoIndustrial', '500000001', 'Aveiro', '234100001', 'geral@tecnoindustrial.pt'),
('MetalPortugal', '500000002', 'Porto', '220100002', 'geral@metalportugal.pt'),
('ElectroComponentes', '500000003', 'Lisboa', '210100003', 'geral@electrocomponentes.pt'),
('FerramentasPro', '500000004', 'Braga', '253100004', 'geral@ferramentaspro.pt'),
('IndustriaGlobal', '500000005', 'Coimbra', '239100005', 'geral@industriaglobal.pt'),
('AutoPecas', '500000006', 'Leiria', '244100006', 'geral@autopecas.pt'),
('MaquinasIndustriais', '500000007', 'Viseu', '232100007', 'geral@maquinasindustriais.pt'),
('EquipamentosNorte', '500000008', 'Guimaraes', '253100008', 'geral@equipamentosnorte.pt'),
('ComponentesSul', '500000009', 'Faro', '289100009', 'geral@componentessul.pt'),
('TecnologiaAvancada', '500000010', 'Setubal', '265100010', 'geral@tecnologiaavancada.pt'),
('MaterialEletrico', '500000011', 'Aveiro', '234100011', 'geral@materialeletrico.pt'),
('FerragensPortugal', '500000012', 'Porto', '220100012', 'geral@ferragensportugal.pt'),
('IndustriaMetalica', '500000013', 'Braga', '253100013', 'geral@industriametalica.pt'),
('EquipamentosTecnicos', '500000014', 'Lisboa', '210100014', 'geral@equipamentostecnicos.pt'),
('PecasIndustriais', '500000015', 'Coimbra', '239100015', 'geral@pecasindustriais.pt'),
('AutomacaoIndustrial', '500000016', 'Aveiro', '234100016', 'geral@automacaoindustrial.pt'),
('FerramentasIndustriais', '500000017', 'Leiria', '244100017', 'geral@ferramentasindustriais.pt'),
('SolucoesTecnicas', '500000018', 'Viseu', '232100018', 'geral@solucoestecnicas.pt'),
('EquipamentosModernos', '500000019', 'Porto', '220100019', 'geral@equipamentosmodernos.pt'),
('ComponentesIndustriais', '500000020', 'Lisboa', '210100020', 'geral@componentesindustriais.pt');
GO

INSERT INTO Produto (nome, categoria, precoReferencia)
VALUES
('Motor Eletrico', 'Equipamentos Industriais', 450.00),
('Sensor Temperatura', 'Sensores', 35.50),
('Parafusos M8', 'Ferragens', 0.25),
('Rolamento Industrial', 'Componentes Mecanicos', 18.75),
('Controlador PLC', 'Automacao', 850.00),
('Cabo Eletrico', 'Material Eletrico', 2.50),
('Interruptor Industrial', 'Material Eletrico', 15.00),
('Bomba Hidraulica', 'Equipamentos Industriais', 620.00),
('Valvula Pneumatica', 'Pneumatica', 75.00),
('Correia Transmissao', 'Componentes Mecanicos', 42.00),
('Sensor Proximidade', 'Sensores', 48.00),
('Fonte Alimentacao', 'Eletronica', 95.00),
('Disjuntor Industrial', 'Material Eletrico', 65.00),
('Painel Controlo', 'Automacao', 1250.00),
('Motor Passo', 'Automacao', 210.00),
('Tubo Pneumatico', 'Pneumatica', 12.50),
('Filtro Industrial', 'Componentes Mecanicos', 32.00),
('Redutor Velocidade', 'Equipamentos Industriais', 390.00),
('Rele Industrial', 'Eletronica', 22.00),
('Transformador', 'Material Eletrico', 480.00);
GO

