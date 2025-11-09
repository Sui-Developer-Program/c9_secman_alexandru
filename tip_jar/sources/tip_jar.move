
/// sui move new tip_jar
/// sui move build


module tip_jar::tip_jar;

use sui::sui::SUI;
use sui::coin::Coin;

public struct TipJar has key{
    id: UID,
    amount: u64,
    no_of_tips: u64,
    owner: address,
}


fun init(ctx: &mut TxContext) {
    let tip_jar = TipJar{
        id: object::new(ctx),//creaza un nou UID
        amount: 0,
        no_of_tips: 0,
        owner: ctx.sender(),//adresa celui care initiaza tranz

    };
    sui::transfer::share_object(tip_jar);//transferam ob creat in contul celui care a initiat tranz
}

public fun tip(tip_jar: &mut TipJar, payment: Coin<SUI>){
    tip_jar.no_of_tips = tip_jar.no_of_tips + 1;
    tip_jar.amount = tip_jar.amount + payment.balance().value();

    sui::transfer::public_transfer(payment, tip_jar.owner);//transfer banii din coin in contul owner-ului
}

