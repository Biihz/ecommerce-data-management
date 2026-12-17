DROP TABLE IF EXISTS MC_BAIRRO CASCADE 
;

DROP TABLE IF EXISTS MC_CATEGORIA_PROD CASCADE 
;

DROP TABLE IF EXISTS MC_CIDADE CASCADE 
;

DROP TABLE IF EXISTS MC_CLASSIFICACAO_VIDEO CASCADE 
;

DROP TABLE IF EXISTS MC_CLI_FISICA CASCADE 
;

DROP TABLE IF EXISTS MC_CLI_JURIDICA CASCADE 
;

DROP TABLE IF EXISTS MC_CLIENTE CASCADE 
;

DROP TABLE IF EXISTS MC_DEPTO CASCADE 
;

DROP TABLE IF EXISTS MC_END_CLI CASCADE 
;

DROP TABLE IF EXISTS MC_END_FUNC CASCADE 
;

DROP TABLE IF EXISTS MC_ESTADO CASCADE 
;

DROP TABLE IF EXISTS MC_FUNCIONARIO CASCADE 
;

DROP TABLE IF EXISTS MC_LOGRADOURO CASCADE 
;

DROP TABLE IF EXISTS MC_PRODUTO CASCADE 
;

DROP TABLE IF EXISTS MC_SGV_SAC CASCADE 
;

DROP TABLE IF EXISTS MC_VIDEO CASCADE 
;

DROP TABLE IF EXISTS MC_VISUALIZACAO_VIDEO CASCADE 
;

-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE MC_ESTADO (
    MC_ESTADO_ID SERIAL PRIMARY KEY,
    SG_ESTADO CHAR(2) NOT NULL,
    NM_ESTADO VARCHAR(30) NOT NULL
)
;

-- COMMENT ON COLUMN MC_ESTADO.SG_ESTADO IS 'Esta coluna ira receber a siga do Estado. Esse conteúdo é obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_ESTADO.NM_ESTADO IS 'Esta coluna irá receber o nome do estado' 
-- ;

CREATE TABLE MC_CIDADE 
( 
    MC_CIDADE_ID SERIAL PRIMARY KEY, 
    CD_CIDADE INT NOT NULL, 
    SG_ESTADO CHAR(2) NOT NULL, 
    NM_CIDADE VARCHAR(60) NOT NULL, 
    CD_IBGE INT, 
    NR_DDD INT CHECK (NR_DDD BETWEEN 10 AND 99), 
    MC_ESTADO_ID INT NOT NULL
);

-- COMMENT ON COLUMN MC_CIDADE.CD_CIDADE IS 'Esta coluna irá receber o codigo da cidade e seu conteúdo é obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_CIDADE.SG_ESTADO IS 'Esta coluna ira receber a siga do Estado. Esse conteúdo é obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_CIDADE.NM_CIDADE IS 'Esta coluna ira receber o nome da Cidade. Esse conteúdo é obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_CIDADE.CD_IBGE IS 'Esta coluna irá receber o código do IBGE que fornece informações para geração da NFe.' 
-- ;

-- COMMENT ON COLUMN MC_CIDADE.NR_DDD IS 'Esta coluna irá receber o número do DDD da cidade para ser utilizado no contato telefônico. Seu conteudo é opcional.' 
-- ;

CREATE TABLE MC_BAIRRO (
    MC_BAIRRO_ID SERIAL PRIMARY KEY,
    CD_BAIRRO INTEGER NOT NULL,
    CD_CIDADE INTEGER NOT NULL,
    NM_BAIRRO VARCHAR(45) NOT NULL,
    NM_ZONA_BAIRRO VARCHAR(20),
    MC_CIDADE_ID INTEGER NOT NULL,
    CONSTRAINT FK_MC_BAIRRO_CIDADE FOREIGN KEY (MC_CIDADE_ID) REFERENCES MC_CIDADE(MC_CIDADE_ID)
)
;

-- COMMENT ON COLUMN MC_BAIRRO.CD_BAIRRO IS 'Esta coluna irá receber o codigo do bairro e seu conteúdo é obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_BAIRRO.CD_CIDADE IS 'Esta coluna irá receber o codigo da cidade e seu conteúdo é obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_BAIRRO.NM_BAIRRO IS 'Esta coluna ira receber o nome do Bairro. Esse conteúdo é obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_BAIRRO.NM_ZONA_BAIRRO IS 'Esta coluna irá receber a localização da zona onde se encontra o bairro. Alguns exemplos: Zona Norte, Zona Sul, Zona Leste, Zona Oeste, Centro.' 
-- ;

CREATE TABLE MC_CATEGORIA_PROD (
    CD_CATEGORIA SERIAL PRIMARY KEY,
    TP_CATEGORIA CHAR(1) CHECK (TP_CATEGORIA IN ('V','P')) NOT NULL,
    DS_CATEGORIA VARCHAR(500) UNIQUE NOT NULL,
    DT_INICIO DATE NOT NULL,
    DT_TERMINO DATE,
    ST_CATEGORIA CHAR(1) CHECK (ST_CATEGORIA IN ('A','I')) NOT NULL
);

-- COMMENT ON COLUMN MC_CATEGORIA_PROD.CD_CATEGORIA IS 'Essa coluna irá armazenar a chave primária da tabela de categoria de produtos da Melhores Compras. Cada categoria nova cadastrada será acionada a Sequence SQ_MC_CATEGORIA que se encarregará de gerar o próximo número único da categoria.';

-- COMMENT ON COLUMN MC_CATEGORIA_PROD.TP_CATEGORIA IS 'Nessa coluna será armazenado o tipo de categoria que poderá ser (V)ídeo ou (P)roduto. Seu conteúdo deve ser obrigatório.';

-- COMMENT ON COLUMN MC_CATEGORIA_PROD.DS_CATEGORIA IS 'Essa coluna irá armazenar a descrição da categoria de produtos da Melhores Compras. Cada categoria tem uma descrição única e serve para organizar os produtos em categorias similares, melhorando a tomada de decisão.';

-- COMMENT ON COLUMN MC_CATEGORIA_PROD.DT_INICIO IS 'Essa coluna irá receber a data de início da categoria. Seu formato é dd/mm/yyyy e seu conteúdo deve ser sempre obrigatório.';

-- COMMENT ON COLUMN MC_CATEGORIA_PROD.DT_TERMINO IS 'Essa coluna irá receber a data de encerramento da categoria. Seu formato é dd/mm/yyyy e seu conteúdo deve ser sempre opcional. Conteúdo obrigatório significa que a categoria foi encerrada a partir da data término. Já o conteúdo opcional indica que a categoria está ativa e operante.';

-- COMMENT ON COLUMN MC_CATEGORIA_PROD.ST_CATEGORIA IS 'Essa coluna irá armazenar o status da categoria da Melhores Compras. Os valores permitidos aqui são: A(tivo) e I(nativo).';

CREATE TABLE MC_PRODUTO (
    MC_PRODUTO_ID SERIAL PRIMARY KEY,
    CD_PRODUTO INT UNIQUE NOT NULL,
    CD_CATEGORIA INT NOT NULL,
    NR_CD_BARRAS_PROD VARCHAR(50),
    DS_PRODUTO VARCHAR(80) UNIQUE NOT NULL,
    VL_UNITARIO DECIMAL(8, 2) CHECK (VL_UNITARIO > 0) NOT NULL,
    TP_EMBALAGEM VARCHAR(15),
    ST_PRODUTO CHAR(1) CHECK (ST_PRODUTO IN ('A','I')),
    VL_PERC_LUCRO DECIMAL(8, 2),
    DS_COMPLETA_PROD VARCHAR(4000) NOT NULL,
    FOREIGN KEY (CD_CATEGORIA) REFERENCES MC_CATEGORIA_PROD(CD_CATEGORIA)
);

-- COMMENT ON COLUMN MC_PRODUTO.CD_PRODUTO IS 'Essa coluna irá armazenar a chave primária da tabela de produtos da Melhorees Compras. A cada produto cadastrado será acionada a Sequence  SQ_MC_PRODUTO que se encarregará de gerar o próximo número único do produto.' 
-- ;

-- COMMENT ON COLUMN MC_PRODUTO.CD_CATEGORIA IS 'Essa coluna irá armazenar a chave primária da tabela de categoria de produtos da Melhorees Compras. Cada categoria nova cadastrada  será acionada a Sequence  SQ_MC_CATEGORIA que se encarregará de gerar o próximo número único da categoria..' 
-- ;

-- COMMENT ON COLUMN MC_PRODUTO.NR_CD_BARRAS_PROD IS 'Essa coluna irá armazenar o número do codigo de barras  do produto. Seu conteúdo deve ser opcional.' 
-- ;

-- COMMENT ON COLUMN MC_PRODUTO.DS_PRODUTO IS 'Essa coluna irá armazenar a descrição principal do produto. Seu conteúdo deve ser  obrigatorio.' 
-- ;

-- COMMENT ON COLUMN MC_PRODUTO.VL_UNITARIO IS 'Essa coluna irá armazenar o valor unitário do produto. Seu conteúdo deve ser > 0 ' 
-- ;

-- COMMENT ON COLUMN MC_PRODUTO.TP_EMBALAGEM IS 'Essa coluna irá armazenar o tipo de embalagem do produto. Seu conteúdo pode ser opcional.' 
-- ;

-- COMMENT ON COLUMN MC_PRODUTO.ST_PRODUTO IS 'Essa coluna irá armazenar o stauts do produto da Melhorees Compras. Os valores permitidos aqui são: A(tivo) e I(nativo).' 
-- ;

-- COMMENT ON COLUMN MC_PRODUTO.VL_PERC_LUCRO IS 'Essa coluna irá armazenar o percentual  do lucro médio para cada produto. Seu conteúdo deve ser opcional.' 
-- ;

-- COMMENT ON COLUMN MC_PRODUTO.DS_COMPLETA_PROD IS 'Essa coluna irá armazenar a descrição completa do produto. Seu conteúdo deve ser  obrigatorio.' 
-- ;

CREATE TABLE MC_CLASSIFICACAO_VIDEO (
    MC_CLASSIFICACAO_VIDEO_ID SERIAL PRIMARY KEY,
    CD_CLASSIFICACAO_VIDEO INT NOT NULL,
    DS_PRODUTO VARCHAR(255) UNIQUE NOT NULL
);

-- COMMENT ON COLUMN MC_CLASSIFICACAO_VIDEO.DS_PRODUTO IS '(obrigatório, UNIQUE)';

CREATE TABLE MC_CLIENTE 
(
    MC_CLIENTE_ID SERIAL PRIMARY KEY,
    NR_CLIENTE INT UNIQUE NOT NULL,
    NM_CLIENTE VARCHAR(160) UNIQUE NOT NULL,
    QT_ESTRELAS INT CHECK (QT_ESTRELAS BETWEEN 1 AND 5),
    VL_MEDIO_COMPRA DECIMAL(10, 2) NOT NULL,
    ST_CLIENTE CHAR(1) NOT NULL CHECK (ST_CLIENTE IN ('A', 'I')),
    DS_EMAIL VARCHAR(100) CHECK (DS_EMAIL LIKE '%@%'),
    NR_TELEFONE VARCHAR(20),
    NM_LOGIN VARCHAR(50) UNIQUE NOT NULL,
    DS_SENHA VARCHAR(50) NOT NULL
)
;

-- COMMENT ON COLUMN MC_CLIENTE.NR_CLIENTE IS 'Essa coluna irá armazenar o código único do cliente na plataforma ecommerce da Melhores Compras.Seu conteúdo deve ser obrigatório, único e preenhcido a  parrtir da chamada de sequence  SQ_MC_CLIENTE, a qual terá sempre o número disponivel para uso.' 
-- ;

-- COMMENT ON COLUMN MC_CLIENTE.NM_CLIENTE IS 'Essa coluna irá armazenar o nome do cliente na plataforma ecommerce da Melhores Compras.Seu conteúdo deve ser obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_CLIENTE.QT_ESTRELAS IS 'Essa coluna irá armazenar a quantiade de estrelas do cliente na plataforma ecommerce da Melhores Compras.Seu conteúdo deve ser opcional e ser possível de estar entre 1 e 5 estrelas.' 
-- ;

-- COMMENT ON COLUMN MC_CLIENTE.VL_MEDIO_COMPRA IS 'Essa coluna irá armazenar o valor  médio de gastos f eito pelo cliente na plataforma ecommerce da Melhores Compras.Seu conteúdo deve ser obrigatório e deve ser calculado diariamente.' 
-- ;

-- COMMENT ON COLUMN MC_CLIENTE.ST_CLIENTE IS 'Essa coluna irá armazenar o stauts do cliente da Melhorees Compras. Os valores permitidos aqui são: A(tivo) e I(nativo).' 
-- ;

-- COMMENT ON COLUMN MC_CLIENTE.DS_EMAIL IS 'Essa coluna irá armazenar o email  do cliente da Melhorees Compras. No minimo é esperado um email contendo o caractere (@) em seu conteúdo.' 
-- ;

-- COMMENT ON COLUMN MC_CLIENTE.NR_TELEFONE IS 'Essa coluna irá armazenar o número do cliente da Melhorees Compras. A mascara de armazenamento deve ser: (<nr_ddd>) 99999-9999 e  deve ser utilizada pré definida.' 
-- ;

-- COMMENT ON COLUMN MC_CLIENTE.NM_LOGIN IS 'Essa coluna irá armazenar o login de cada cliente na plataforma ecommerce da Melhores Compras. Seu conteúdo deve ser obrigatório e  único para cada cliente.' 
-- ;

-- COMMENT ON COLUMN MC_CLIENTE.DS_SENHA IS 'Essa coluna irá armazenar a senha de cada cliente na plataforma ecommerce da Melhores Compras.Seu conteúdo deve ser obrigatório.' 
-- ;

CREATE TABLE MC_CLI_FISICA (
    NR_CLIENTE INT PRIMARY KEY,
    DT_NASCIMENTO DATE NOT NULL,
    FL_SEXO_BIOLOGICO CHAR(1) NOT NULL,
    DS_GENERO VARCHAR(100),
    NR_CPF VARCHAR(14) UNIQUE NOT NULL,
    MC_CLIENTE_ID INT NOT NULL
)
;

-- COMMENT ON COLUMN MC_CLI_FISICA.NR_CLIENTE IS 'Essa coluna irá armazenar o código único do cliente na plataforma ecommerce da Melhores Compras.Seu conteúdo deve ser obrigatório, único e preenhcido a  parrtir da tabela NC_CLIENTE. ' 
-- ;

-- COMMENT ON COLUMN MC_CLI_FISICA.DT_NASCIMENTO IS 'Essa coluna irá armazenar a data de nascimento do cliente na plataforma ecommerce da Melhores Compras.Seu conteúdo deve ser obrigatório. ' 
-- ;

-- COMMENT ON COLUMN MC_CLI_FISICA.FL_SEXO_BIOLOGICO IS 'Essa coluna irá armazenar o sexo biológico do cliente na plataforma ecommerce da Melhores Compras.Seu conteúdo deve ser obrigatório.. ' 
-- ;

-- COMMENT ON COLUMN MC_CLI_FISICA.DS_GENERO IS 'Genero do sexo do Cliente. Seu conteúdo deve ser obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_CLI_FISICA.NR_CPF IS 'Essa coluna irá armazenar o número do CPF do cliente na plataforma ecommerce da Melhores Compras.Seu conteúdo deve ser obrigatório. ' 
-- ;

CREATE TABLE MC_CLI_JURIDICA (
    NR_CLIENTE INT PRIMARY KEY,
    DT_FUNDACAO DATE,
    NR_CNPJ VARCHAR(20),
    NR_INSCR_EST VARCHAR(15),
    MC_CLIENTE_ID INT NOT NULL
)
;

-- COMMENT ON COLUMN MC_CLI_JURIDICA.NR_CLIENTE IS 'Essa coluna irá armazenar o código único do cliente na plataforma ecommerce da Melhores Compras.Seu conteúdo deve ser obrigatório, único e preenhcido a  parrtir da tabela NC_CLIENTE. ' 
-- ;

-- COMMENT ON COLUMN MC_CLI_JURIDICA.DT_FUNDACAO IS 'Essa coluna irá armazenar data  de fundação do cliente na plataforma ecommerce da Melhores Compras.Seu conteúdo deve ser obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_CLI_JURIDICA.NR_CNPJ IS 'Essa coluna irá armazenar o  numero do CNPJ do cliente na plataforma ecommerce da Melhores Compras.Seu conteúdo deve ser obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_CLI_JURIDICA.NR_INSCR_EST IS 'Essa coluna irá armazenar o  numero da Inscrição Estadual  do cliente na plataforma ecommerce da Melhores Compras.Seu conteúdo deve ser opcional' 
-- ;

CREATE TABLE MC_DEPTO (
    MC_DEPTO_ID SERIAL PRIMARY KEY,
    CD_DEPTO INT NOT NULL,
    NM_DEPTO VARCHAR(100) NOT NULL,
    ST_DEPTO CHAR(1) NOT NULL CHECK (ST_DEPTO IN ('A', 'I'))
)
;

-- COMMENT ON COLUMN MC_DEPTO.CD_DEPTO IS 'Esta coluna irá receber o codigo do departamento  e seu conteúdo é obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_DEPTO.NM_DEPTO IS 'Esta coluna irá receber o nome do  departamento  e seu conteúdo é obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_DEPTO.ST_DEPTO IS 'Esta coluna irá receber o status do  departamento  e seu conteúdo é obrigatório. Os valores possíveis são: (A)tivo e (I)nativo.' 
-- ;

CREATE TABLE MC_LOGRADOURO (
    MC_LOGRADOURO_ID SERIAL PRIMARY KEY,
    CD_LOGRADOURO INT NOT NULL,
    CD_BAIRRO INT NOT NULL,
    NM_LOGRADOURO VARCHAR(160) NOT NULL,
    NR_CEP INT,
    MC_BAIRRO_ID INT NOT NULL,
    FOREIGN KEY (MC_BAIRRO_ID) REFERENCES MC_BAIRRO(MC_BAIRRO_ID)
)
;

-- COMMENT ON COLUMN MC_LOGRADOURO.CD_LOGRADOURO IS 'Esta coluna irá receber o código do logradouro e seu conteúdo é obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_LOGRADOURO.CD_BAIRRO IS 'Esta coluna irá receber o codigo do bairro e seu conteúdo é obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_LOGRADOURO.NM_LOGRADOURO IS 'Esta coluna irá receber o nome do logradouro e seu conteúdo é obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_LOGRADOURO.NR_CEP IS 'Esta coluna irá receber o numero do CEP do Logradouro e seu conteúdo é obrigatório.' 
-- ;

CREATE TABLE MC_END_CLI (
    NR_CLIENTE INT NOT NULL,
    CD_LOGRADOURO_CLI INT NOT NULL,
    NR_END INT NOT NULL,
    DS_COMPLEMENTO_END VARCHAR(80),
    DT_INICIO DATE,
    DT_TERMINO DATE,
    ST_END CHAR(1) CHECK (ST_END IN ('A', 'I')),
    MC_CLIENTE_ID INT NOT NULL,
    MC_LOGRADOURO_ID INT NOT NULL,
    PRIMARY KEY (NR_CLIENTE, CD_LOGRADOURO_CLI)
)
;

-- COMMENT ON COLUMN MC_END_CLI.NR_CLIENTE IS 'Esta coluna irá receber o número do cliente e seu conteúdo é obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_END_CLI.CD_LOGRADOURO_CLI IS 'Esta coluna irá receber o código do logradouro  do cliente e seu conteúdo é obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_END_CLI.NR_END IS 'Número do Endereço do Cliente. O número da Rua/Localidade onde o cliente está associado.' 
-- ;

-- COMMENT ON COLUMN MC_END_CLI.DS_COMPLEMENTO_END IS 'Esta coluna irá receber o complemento do endereço do cliente e seu conteúdo pode ser opcional.' 
-- ;

-- COMMENT ON COLUMN MC_END_CLI.DT_INICIO IS 'Data de início do endereço associado ao cliente.' 
-- ;

-- COMMENT ON COLUMN MC_END_CLI.DT_TERMINO IS 'Data de término do endereço associado ao cliente.' 
-- ;

-- COMMENT ON COLUMN MC_END_CLI.ST_END IS 'Status do endereço. (A)itvo ou (I)nativo.' 
-- ;

CREATE TABLE MC_FUNCIONARIO (
    MC_FUNCIONARIO_ID SERIAL PRIMARY KEY,
    CD_FUNCIONARIO INT UNIQUE NOT NULL,
    CD_DEPTO INT NOT NULL,
    CD_GERENTE INT,
    NM_FUNCIONARIO VARCHAR(160) NOT NULL,
    DT_NASCIMENTO DATE NOT NULL,
    FL_SEXO_BIOLOGICO CHAR(1) NOT NULL CHECK (FL_SEXO_BIOLOGICO IN ('F', 'M', 'O')), -- Corrigido para incluir 'O' para outros
    DS_GENERO VARCHAR(100),
    DS_CARGO VARCHAR(80) NOT NULL,
    VL_SALARIO DECIMAL(10, 2) NOT NULL,
    DS_EMAIL VARCHAR(80) NOT NULL,
    CPF_FUNC VARCHAR(14) UNIQUE NOT NULL,
    TL_FUNC VARCHAR(20) NOT NULL,
    ST_FUNC CHAR(1) CHECK (ST_FUNC IN ('A', 'I')),
    DT_CADASTRAMENTO DATE,
    DT_DESLIGAMENTO DATE,
    MC_DEPTO_ID INT NOT NULL,
    MC_FUNCIONARIO_ID2 INT,
    FOREIGN KEY (MC_DEPTO_ID) REFERENCES MC_DEPTO(MC_DEPTO_ID),
    FOREIGN KEY (MC_FUNCIONARIO_ID2) REFERENCES MC_FUNCIONARIO(MC_FUNCIONARIO_ID)
)
;

-- COMMENT ON COLUMN MC_FUNCIONARIO.CD_FUNCIONARIO IS 'Esta coluna irá receber o codigo do funcionário e seu conteúdo é obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_FUNCIONARIO.CD_DEPTO IS 'Esta coluna irá receber o codigo do departamento onde o funcionario trabalha  e seu conteúdo é obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_FUNCIONARIO.CD_GERENTE IS 'Esta coluna irá receber o codigo do gestor do funcionario trabalha  e seu conteúdo é opcional.' 
-- ;

-- COMMENT ON COLUMN MC_FUNCIONARIO.NM_FUNCIONARIO IS 'Esta coluna irá receber o nome do funcionário e seu conteúdo é obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_FUNCIONARIO.DT_NASCIMENTO IS 'Esta coluna irá receber a data de nascimento  do funcionário e seu conteúdo é obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_FUNCIONARIO.FL_SEXO_BIOLOGICO IS 'Esta coluna irá receber o sexo biológico do funcionário e seu conteúdo é obrigatório.Os valores permitidos aqui seriam: (F)eminino; (M)asculino ou (Hermafrodita)' 
-- ;

-- COMMENT ON COLUMN MC_FUNCIONARIO.DS_GENERO IS 'Esta coluna irá receber o genero atribuido ao funcionário e seu conteúdo é opcional.' 
-- ;

-- COMMENT ON COLUMN MC_FUNCIONARIO.DS_CARGO IS 'Esta coluna irá receber o cargo do funcionário e seu conteúdo éobrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_FUNCIONARIO.VL_SALARIO IS 'Esta coluna irá receber o valor do salário do funcionário e seu conteúdo é obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_FUNCIONARIO.DS_EMAIL IS 'Esta coluna irá receber o email do funcionário e seu conteúdo é obrigatóriol.' 
-- ;

-- COMMENT ON COLUMN MC_FUNCIONARIO.CPF_FUNC IS 'O número do CPF do funcionário deve ser único e a sugestão aqui é criar uma constraint do tipo UNIQUE para essa coluna.' 
-- ;

-- COMMENT ON COLUMN MC_FUNCIONARIO.TL_FUNC IS 'Telefone do funcionário: (obrigatório, RN21)' 
-- ;

-- COMMENT ON COLUMN MC_FUNCIONARIO.ST_FUNC IS 'Essa coluna irá armazenar o stauts do funcionário da Melhorees Compras. Os valores permitidos aqui são: A(tivo) e I(nativo).' 
-- ;

-- COMMENT ON COLUMN MC_FUNCIONARIO.DT_CADASTRAMENTO IS 'Data de cadastramento do Funcionario' 
-- ;

-- COMMENT ON COLUMN MC_FUNCIONARIO.DT_DESLIGAMENTO IS 'Data de desligamento  do Funcionario. Seu conteúdo é opcional.' 
-- ;


CREATE TABLE MC_END_FUNC (
    CD_FUNCIONARIO INT NOT NULL,
    CD_LOGRADOURO INT NOT NULL,
    NR_END INT NOT NULL,
    DS_COMPLEMENTO_END VARCHAR(80),
    DT_INICIO DATE NOT NULL,
    DT_TERMINO DATE,
    ST_END CHAR(1) NOT NULL CHECK (ST_END IN ('A', 'I')),
    MC_FUNCIONARIO_ID INT NOT NULL,
    MC_LOGRADOURO_ID INT NOT NULL,
    PRIMARY KEY (CD_FUNCIONARIO, CD_LOGRADOURO)
)
;

-- COMMENT ON COLUMN MC_END_FUNC.NR_END IS 'Número do Endereço do Cliente. O número da Rua/Localidade onde o cliente está associado.' 
-- ;

-- COMMENT ON COLUMN MC_END_FUNC.DT_INICIO IS 'Data de início do endereço associado ao cliente.' 
-- ;

-- COMMENT ON COLUMN MC_END_FUNC.DT_TERMINO IS 'Data de término do endereço associado ao cliente.' 
-- ;

CREATE TABLE MC_SGV_SAC (
    CD_PRODUTO INT NOT NULL,
    CD_FUNCIONARIO INT NOT NULL,
    NR_CLIENTE INT NOT NULL,
    NR_SAC SERIAL,
    DS_DETALHADA_SAC TEXT NOT NULL,
    DT_ABERTURA_SAC DATE NOT NULL,
    HR_ABERTURA_SAC INT NOT NULL,
    DT_ATENDIMENTO DATE,
    HR_ATENDIMENTO_SAC INT,
    NR_TEMPO_TOTAL_SAC INT NOT NULL,
    DS_DETALHADA_RETORNO_SAC TEXT,
    TP_SAC CHAR(1) NOT NULL CHECK (TP_SAC IN ('S', 'D', 'E')),
    ST_SAC CHAR(1) NOT NULL CHECK (ST_SAC IN ('E', 'C', 'F', 'X')),
    NR_INDICE_SATISFACAO INT CHECK (NR_INDICE_SATISFACAO BETWEEN 1 AND 10),
    MC_FUNCIONARIO_ID INT NOT NULL,
    MC_PRODUTO_ID INT NOT NULL,
    MC_CLIENTE_ID INT NOT NULL,
    CD_PRODUTO1 INT NOT NULL,
    CD_CATEGORIA INT NOT NULL,
    PRIMARY KEY (NR_SAC, NR_CLIENTE, CD_PRODUTO, CD_FUNCIONARIO),
    FOREIGN KEY (MC_FUNCIONARIO_ID) REFERENCES MC_FUNCIONARIO(MC_FUNCIONARIO_ID),
    FOREIGN KEY (MC_PRODUTO_ID) REFERENCES MC_PRODUTO(MC_PRODUTO_ID),
    FOREIGN KEY (MC_CLIENTE_ID) REFERENCES MC_CLIENTE(MC_CLIENTE_ID),
    FOREIGN KEY (CD_CATEGORIA) REFERENCES MC_CATEGORIA_PROD(CD_CATEGORIA)
);

-- COMMENT ON COLUMN MC_SGV_SAC.CD_PRODUTO IS 'Essa coluna irá armazenar a chave primária da tabela de produtos da Melhorees Compras. A cada produto cadastrado será acionada a Sequence  SQ_MC_PRODUTO que se encarregará de gerar o próximo número único do produto.' 
-- ;

-- COMMENT ON COLUMN MC_SGV_SAC.CD_FUNCIONARIO IS 'Esta coluna irá receber o codigo do funcionário e seu conteúdo é obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_SGV_SAC.NR_CLIENTE IS 'Essa coluna irá armazenar o código único do cliente na plataforma ecommerce da Melhores Compras.Seu conteúdo deve ser obrigatório, único e preenhcido a  parrtir da tabela NC_CLIENTE. ' 
-- ;

-- COMMENT ON COLUMN MC_SGV_SAC.NR_SAC IS 'Essa coluna irá armazenar a chave primária da tabela de SAC de vídeo  da Melhorees Compras. A cada SAC cadastrado pelo cliente será acionada a Sequence  SQ_MC_SGV_SAC que se encarregará de gerar o próximo número único do chamado SAC feito pelo Cliente.' 
-- ;

-- COMMENT ON COLUMN MC_SGV_SAC.DS_DETALHADA_SAC IS 'Essa coluna  irá  receber a descrição completa do SAC aberto pelo cliente. Seu conteudo deve ser obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_SGV_SAC.DT_ABERTURA_SAC IS 'Essa coluna  irá  receber a data e horário do SAC aberto pelo cliente. Seu conteudo deve ser obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_SGV_SAC.HR_ABERTURA_SAC IS 'Essa coluna  irá  receber a hora do SAC aberto pelo cliente. Seu conteudo deve ser obrigatório.' 
-- ;

-- COMMENT ON COLUMN MC_SGV_SAC.DT_ATENDIMENTO IS 'Essa coluna  irá  receber a data e horário do atendmiento SAC feita pelo funcionário da Melhores Compras. Seu conteudo deve ser opcional..' 
-- ;

-- COMMENT ON COLUMN MC_SGV_SAC.HR_ATENDIMENTO_SAC IS 'Essa coluna  irá  receber a hora do SAC do atendimento  feito  pelo funcionario da Melhores Compras. Seu conteudo deve ser opcional.' 
-- ;

-- COMMENT ON COLUMN MC_SGV_SAC.NR_TEMPO_TOTAL_SAC IS 'Essa coluna  irá  receber o tempo total em horas  (HH24) computado desde a abertura até a conclusão dele. A unidade de medida é horas, ou seja, em quantas horas o chamado foi concluído desde a sua abertura.' 
-- ;

-- COMMENT ON COLUMN MC_SGV_SAC.DS_DETALHADA_RETORNO_SAC IS 'Essa coluna  irá  receber a descrição detalhada do retorno feito pelo funcionário a partir da solicitação do cliente. Seu conteúdo deve ser opcional e preenchido pelo funcionário.' 
-- ;

-- COMMENT ON COLUMN MC_SGV_SAC.TP_SAC IS 'Essa coluna  irá  receber o TIPO  do chamado SAC aberto pelo cliente.  Seu conteúdo deve ser  obrigatório e os possíveis valores são: (S)ugestão; (D)úvida ou  (E)logio.' 
-- ;

-- COMMENT ON COLUMN MC_SGV_SAC.ST_SAC IS 'Essa coluna  irá  receber o STATUS  do chamado SAC aberto pelo cliente.  Seu conteúdo deve ser  obrigatório e os possíveis valores são: (E)m Atendimento; (C)ancelado; (F)echado ou (X)Fechado com Insatisfação do cliente.' 
-- ;

-- COMMENT ON COLUMN MC_SGV_SAC.NR_INDICE_SATISFACAO IS 'Essa coluna  irá  receber o índice de satisfação, , computado como um valor simples de 1 a 10, onde 1 refere-se ao cliente menos satisfeito e 10 o cliente mais satisfeito. Esse índice de satisfação é opcional e informado pelo cliente ao final do atendimento.' 
-- ;

CREATE TABLE MC_VIDEO (
    CD_PRODUTO INT NOT NULL,
    CD_CLASSIFICACAO_VIDEO INT NOT NULL,
    CD_VIDEO SERIAL,
    DT_CADASTRO DATE NOT NULL,
    ST_VIDEO CHAR(1) CHECK (ST_VIDEO IN ('A', 'I')),
    MC_CLASSIFICACAO_VIDEO_ID INT NOT NULL,
    DS_COMPLETA_PROD TEXT NOT NULL,
    DS_PRODUTO VARCHAR(80) NOT NULL,
    PRIMARY KEY (CD_VIDEO, CD_PRODUTO, CD_CLASSIFICACAO_VIDEO),
    FOREIGN KEY (MC_CLASSIFICACAO_VIDEO_ID) REFERENCES MC_CLASSIFICACAO_VIDEO(MC_CLASSIFICACAO_VIDEO_ID),
    FOREIGN KEY (CD_PRODUTO) REFERENCES MC_PRODUTO(CD_PRODUTO)
)
;

-- COMMENT ON COLUMN MC_VIDEO.CD_VIDEO IS 'Vídeos só podem ser exibidos se o status for "A"' 
-- ;

-- COMMENT ON COLUMN MC_VIDEO.ST_VIDEO IS 'Os valores permitidos aqui são: A(tivo) e I(nativo).' 
-- ;

CREATE TABLE MC_VISUALIZACAO_VIDEO (
    CD_PRODUTO INT NOT NULL,
    CD_VISUALIZACAO SERIAL,
    HR_VISUALIZACAO TIME NOT NULL,
    DT_VISUALIZACAO DATE NOT NULL,
    NR_CLIENTE INT,
    CD_VIDEO INT NOT NULL,
    CD_CLASSIFICACAO_VIDEO INT NOT NULL,
    MC_CLIENTE_ID INT NOT NULL,
    PRIMARY KEY (CD_VISUALIZACAO, CD_PRODUTO),
    FOREIGN KEY (CD_VIDEO, CD_PRODUTO, CD_CLASSIFICACAO_VIDEO) REFERENCES MC_VIDEO (CD_VIDEO, CD_PRODUTO, CD_CLASSIFICACAO_VIDEO),
    FOREIGN KEY (MC_CLIENTE_ID) REFERENCES MC_CLIENTE(MC_CLIENTE_ID)
)
;

-- COMMENT ON COLUMN MC_VISUALIZACAO_VIDEO.CD_VISUALIZACAO IS 'Vídeos inativos não podem ser visualizados' 
-- ;

ALTER TABLE MC_BAIRRO
    ADD CONSTRAINT FK_MC_BAIRRO_CIDADE
    FOREIGN KEY (MC_CIDADE_ID)
    REFERENCES MC_CIDADE (MC_CIDADE_ID)
    NOT DEFERRABLE;

ALTER TABLE MC_VIDEO
    ADD CONSTRAINT FK_MC_CD_CLASSIFICACAO_VIDEO
    FOREIGN KEY (MC_CLASSIFICACAO_VIDEO_ID)
    REFERENCES MC_CLASSIFICACAO_VIDEO (MC_CLASSIFICACAO_VIDEO_ID)
    NOT DEFERRABLE;

ALTER TABLE MC_SGV_SAC
    ADD CONSTRAINT FK_MC_CD_FUNCIONARIO
    FOREIGN KEY (MC_FUNCIONARIO_ID)
    REFERENCES MC_FUNCIONARIO (MC_FUNCIONARIO_ID)
    NOT DEFERRABLE;

ALTER TABLE MC_SGV_SAC
    ADD CONSTRAINT FK_MC_CD_PRODUTO
    FOREIGN KEY (MC_PRODUTO_ID, CD_PRODUTO1, CD_CATEGORIA)
    REFERENCES MC_PRODUTO (MC_PRODUTO_ID, CD_PRODUTO, CD_CATEGORIA)
    NOT DEFERRABLE;

ALTER TABLE MC_CIDADE
    ADD CONSTRAINT FK_MC_CIDADE_ESTADO
    FOREIGN KEY (MC_ESTADO_ID)
    REFERENCES MC_ESTADO (MC_ESTADO_ID)
    NOT DEFERRABLE;
	
ALTER TABLE MC_END_CLI
    ADD CONSTRAINT FK_MC_CLIENTE_END
    FOREIGN KEY (MC_CLIENTE_ID)
    REFERENCES MC_CLIENTE (MC_CLIENTE_ID)
    NOT DEFERRABLE;

ALTER TABLE MC_CLI_FISICA
    ADD CONSTRAINT FK_MC_CLIENTE_FISICA
    FOREIGN KEY (MC_CLIENTE_ID)
    REFERENCES MC_CLIENTE (MC_CLIENTE_ID)
    NOT DEFERRABLE;

ALTER TABLE MC_CLI_JURIDICA
    ADD CONSTRAINT FK_MC_CLIENTE_JURIDICA
    FOREIGN KEY (MC_CLIENTE_ID)
    REFERENCES MC_CLIENTE (MC_CLIENTE_ID)
    NOT DEFERRABLE;

ALTER TABLE MC_FUNCIONARIO
    ADD CONSTRAINT FK_MC_DEPTO_FUNC
    FOREIGN KEY (MC_DEPTO_ID)
    REFERENCES MC_DEPTO (MC_DEPTO_ID)
    NOT DEFERRABLE;

ALTER TABLE MC_END_FUNC
    ADD CONSTRAINT FK_MC_END_FUNC
    FOREIGN KEY (MC_FUNCIONARIO_ID)
    REFERENCES MC_FUNCIONARIO (MC_FUNCIONARIO_ID)
    NOT DEFERRABLE;

ALTER TABLE MC_END_FUNC
    ADD CONSTRAINT FK_MC_END_FUNC_LOGRADOURO
    FOREIGN KEY (MC_LOGRADOURO_ID)
    REFERENCES MC_LOGRADOURO (MC_LOGRADOURO_ID)
    NOT DEFERRABLE;

ALTER TABLE MC_FUNCIONARIO
    ADD CONSTRAINT FK_MC_FUNC_SUPERIOR
    FOREIGN KEY (MC_FUNCIONARIO_ID2)
    REFERENCES MC_FUNCIONARIO (MC_FUNCIONARIO_ID)
    NOT DEFERRABLE;

ALTER TABLE MC_LOGRADOURO
    ADD CONSTRAINT FK_MC_LOGRADOURO_BAIRRO
    FOREIGN KEY (MC_BAIRRO_ID)
    REFERENCES MC_BAIRRO (MC_BAIRRO_ID)
    NOT DEFERRABLE;

ALTER TABLE MC_END_CLI
    ADD CONSTRAINT FK_MC_LOGRADOURO_END
    FOREIGN KEY (MC_LOGRADOURO_ID)
    REFERENCES MC_LOGRADOURO (MC_LOGRADOURO_ID)
    NOT DEFERRABLE;

ALTER TABLE MC_VISUALIZACAO_VIDEO
    ADD CONSTRAINT FK_MC_NM_CLIENTEv2
    FOREIGN KEY (MC_CLIENTE_ID)
    REFERENCES MC_CLIENTE (MC_CLIENTE_ID)
    NOT DEFERRABLE;

ALTER TABLE MC_PRODUTO
    ADD CONSTRAINT FK_MC_SUB_CATEGORIA_PROD
    FOREIGN KEY (CD_CATEGORIA)
    REFERENCES MC_CATEGORIA_PROD (CD_CATEGORIA)
    NOT DEFERRABLE;

ALTER TABLE MC_VIDEO
    ADD CONSTRAINT FK_MC_VIDEO
    FOREIGN KEY (CD_PRODUTO)
    REFERENCES MC_PRODUTO (CD_PRODUTO)
    NOT DEFERRABLE;

ALTER TABLE MC_VISUALIZACAO_VIDEO
    ADD CONSTRAINT FK_MC_VIZUALIZACAO
    FOREIGN KEY (CD_VIDEO, CD_PRODUTO, CD_CLASSIFICACAO_VIDEO)
    REFERENCES MC_VIDEO (CD_VIDEO, CD_PRODUTO, CD_CLASSIFICACAO_VIDEO)
    NOT DEFERRABLE;

ALTER TABLE MC_SGV_SAC
    ADD CONSTRAINT SK_MC_NR_CLIENTE
    FOREIGN KEY (MC_CLIENTE_ID)
    REFERENCES MC_CLIENTE (MC_CLIENTE_ID)
    NOT DEFERRABLE;