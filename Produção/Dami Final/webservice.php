<?php
/*============================*\
  Conexão com o banco de dados
\*============================*/

# Informações sobre o banco de dados:
$db_host    = "mysql919.ixwebhosting.com";
$db_nome    = "C317508_dami";
$db_usuario = "C317508_dami";
$db_senha   = "v3THcL5UYx8C";
$db_prefixo = "prea_";
$db_driver  = "mysql";

#Inicia a conexão com o banco de dados.
try
{
    #Cria uma instância do PDO, informando os dados de conexão.
    $db = new PDO("$db_driver:host=$db_host; dbname=$db_nome", $db_usuario, $db_senha);
    #Define os caracteres a serem salvos no banco de dados como UTF-8.
    $db->exec('SET NAMES utf8');
}
catch (PDOException $e)
{
    #Envia um e-mail para o e-mail oficial do site, em caso de erro de conexão.
    mail("felladrin@gmail.com", "Erro no DB do webservice Dami", $e->getMessage());
    #Então não carrega nada mais da página.
    die;
}


/*==================*\
       Funções
\*==================*/

/**
 * Retorna o nome da tabela com o prefixo da tabela adicionado.
 */
function tabela($nome)
{
    global $db_prefixo;
    return $db_prefixo . $nome;
}

/**
 * Retorna a matriz de parâmetros formatada para o PDO.
 */
function paramArray($colunas)
{
    $colunas = str_replace(" ", "", $colunas);
    $colunas = explode(",", $colunas);
    $params = array();
    foreach ($colunas as $c)
    {
        if (!isset($_POST[$c]))
            $_POST[$c] = '';

        $params[":$c"] = $_POST[$c];
    }
    return $params;
}

/**
 * Retorna os placeholders formatados para o PDO.
 */
function placeholders($colunas)
{
    $colunas = str_replace(" ", "", $colunas);
    $colunas = explode(",", $colunas);
    foreach ($colunas as &$c)
    {
        $c = ":$c";
    }
    $colunas = implode(",", $colunas);
    return $colunas;
}

/**
 * Retorna o conjunto de colunas e valores para um UPDATE através do PDO.
 */
function paramSet($colunas)
{
    $colunas = str_replace(" ", "", $colunas);
    $colunas = explode(",", $colunas);
    foreach ($colunas as &$c)
    {
        $c = "$c = :$c";
    }
    $colunas = implode(",", $colunas);
    return $colunas;
}

/**
 * Verifica se usuário já possui cadastro.
 */
function possuiCadastro($id)
{
    global $db;
    $query = $db->prepare("SELECT COUNT(*) FROM " . tabela('dami') . " WHERE id = :id");
    $query->bindParam(':id', $id);
    $query->execute();
    return ($query->fetchColumn() > 0) ? true : false;
}

/**
 * Retorna o número de damis cadastrados.
 */
function contarDamis()
{
    global $db;
    return $db->query("SELECT COUNT(*) FROM " . tabela('dami'))->fetchColumn();
}

/**
 * Adiciona um dami.
 */
function cadastrarDami()
{
    global $db;
    $params = "id, nome, sexo, energia, alimentacao, forca, inteligencia, dinheiro";
    $query = $db->prepare("INSERT INTO " . tabela('dami') . " (" . $params . ") VALUES (" . placeholders($params) . ")");
    $query->execute(paramArray($params));
    return ($query->rowCount() > 0) ? true : false;
}

/**
 * Atualizar as informações de um dami.
 */
function atualizarDami($id)
{
    global $db;
    $params = "id, nome, sexo, energia, alimentacao, forca, inteligencia, dinheiro";
    $query = $db->prepare("UPDATE " . tabela('dami') . " SET " . paramSet($params) . " WHERE id = :id");
    $params = paramArray($params);
    $params[":id"] = $id;
    $query->execute($params);
    return ($query->rowCount() > 0) ? true : false;
}

/**
 * Remove um dami.
 */
function deletarDami($id)
{
    global $db;
    $query = $db->prepare("DELETE FROM " . tabela('dami') . " WHERE id = :id");
    $query->bindParam(':id', $id);
    $query->execute();
    return ($query->rowCount() > 0) ? true : false;
}

/**
 * Retorna as informações de um dami.
 */
function infoDami($id)
{
    global $db;
    $query = $db->prepare("SELECT * FROM " . tabela('dami') . " WHERE id = :id");
    $query->bindParam(':id', $id);
    $query->execute();
    return $query->fetch(PDO::FETCH_ASSOC);
}


/*===========================*\
  Funcionamento do webservice
\*===========================*/

if(isset($_POST['acao'])) # Se o parâmetro 'acao' estiver definido...
{
    switch ($_POST['acao'])
    {
        case "salvar":
        {
            echo atualizarDami($_POST['id']); // booleano
            break;
        }
        case "carregar":
        {
            /*
            header('Content-type: application/json');
            echo json_encode(infoDami($_POST['id'])); // json
            */
            header('Content-type: application/xml');
            echo '<?xml version="1.0" encoding="UTF-8"?>';
            echo '<info>';
            $propriedades = infoDami($_POST['id']);
            foreach($propriedades as $tag => $valor)
            {
                echo '<',$tag,'>',htmlentities($valor),'</',$tag,'>';
            }
            echo '</info>';
            break;
        }
        case "autenticar":
        {
            echo possuiCadastro($_POST['id']); // booleano
            break;
        }
        case "cadastrar":
        {
            echo cadastrarDami(); // booleano
            break;
        }
        case "deletar":
        {
            echo deletarDami($_POST['id']); // booleano
            break;
        }
        case "contar":
        {
            echo contarDamis(); // inteiro
            break;
        }
        default:
        {
            echo "Favor definir uma 'acao' valida!";
            break;
        }
    }
}
else
{
    # Se tentar acessar o webservice sem parâmetros, o usuário é guiado à página da Preá Games.
    header("Location: http://preagames.com.br/",TRUE,301);
}
?>
