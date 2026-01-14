package model;

public class Produto {
    private int idProduto;
    private String nome;
    private String categoria;
    private String descricao;
    private double preco;
    private int estoque;
    private String imagem; // caminho do arquivo (capa)
    private String arquivoPdf; // caminho do anexo PDF
    private String autor;
    private int quantidade;

    // Getters e Setters
    public int getIdProduto() { return idProduto; }
    public void setIdProduto(int idProduto) { this.idProduto = idProduto; }

    public String getNome() { return nome; }
    public void setNome(String nome) { this.nome = nome; }

    public String getCategoria() { return categoria; }
    public void setCategoria(String categoria) { this.categoria = categoria; }

    public String getDescricao() { return descricao; }
    public void setDescricao(String descricao) { this.descricao = descricao; }

    public double getPreco() { return preco; }
    public void setPreco(double preco) { this.preco = preco; }

    public int getEstoque() { return estoque; }
    public void setEstoque(int estoque) { this.estoque = estoque; }

    public String getImagem() { return imagem; }
    public void setImagem(String imagem) { this.imagem = imagem; }

    public String getArquivoPdf() { return arquivoPdf; }
    public void setArquivoPdf(String arquivoPdf) { this.arquivoPdf = arquivoPdf; }

    public String getAutor() { return autor; }
    public void setAutor(String autor) { this.autor = autor; }

    public int getQuantidade() { return quantidade; }
    public void setQuantidade(int quantidade) { this.quantidade = quantidade; }
}
