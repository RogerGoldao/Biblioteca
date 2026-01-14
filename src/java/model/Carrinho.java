package model;

public class Carrinho {
    private int idCarrinho;
    private int idUsuario;
    private int idProduto;
    private int quantidade;
    private Produto produto; // associação
    private double preco;

    public int getIdCarrinho() { return idCarrinho; }
    public void setIdCarrinho(int idCarrinho) { this.idCarrinho = idCarrinho; }

    public int getIdUsuario() { return idUsuario; }
    public void setIdUsuario(int idUsuario) { this.idUsuario = idUsuario; }

    public int getIdProduto() { return idProduto; }
    public void setIdProduto(int idProduto) { this.idProduto = idProduto; }

    public int getQuantidade() { return quantidade; }
    public void setQuantidade(int quantidade) { this.quantidade = quantidade; }

    public Produto getProduto() { return produto; }
    public void setProduto(Produto produto) { this.produto = produto; }
    
    

    public double getPreco() {
        return preco;
    }

    public void setPreco(double preco) {
        this.preco = preco;
    }

}
