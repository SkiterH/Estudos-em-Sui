// Cria módulo para mintagem de NFT#
#[allow(duplicate_alias)] 
//ignorando aviso
module simple_nft::simple_nft {
    // Ferramentas necessárias da Sui
    use sui::object::{Self as object, UID};        // Para criar objetos únicos
    use sui::transfer;                             // Para transferir NFTs
    use sui::tx_context::{Self as tx_context, TxContext}; // Para saber quem está mintando
    use std::string::{Self as string, String};     // Para trabalhar com texto
    use sui::url;                                  // Para URLs de imagem

    // Define como é um NFT
    public struct SimpleNFT has key, store {
        id: UID,                        // ID único do NFT
        name: String,                   // Nome do NFT
        description: String,            // Descrição do NFT
        image_url: url::Url,             // Link da imagem
    }

    // Função para mintar NFT (qualquer um pode chamar)
    public entry fun mint(
        name: vector<u8>,
        description: vector<u8>,
        image_url: vector<u8>,
        ctx: &mut TxContext
    ) {
        transfer::transfer(              // Cria NFT e transfere em uma linha
            SimpleNFT {   
                id: object::new(ctx),                     // Gera ID único
                name: string::utf8(name),                  // Converte nome para texto
                description: string::utf8(description),    // Converte descrição
                image_url: url::new_unsafe_from_bytes(image_url), // Converte URL
            },
            tx_context::sender(ctx)       // Envia para quem chamou a função
        );
    }
}

