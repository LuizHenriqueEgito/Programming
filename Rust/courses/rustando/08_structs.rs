struct USer {
    active: bool,
    username: String,
    email: String,
    sign_in_count: u64,
}

fn main() {
    let muts user = User {
        active: true,
        username: String::from("Egito"),
        email: String::from("egito@gmail.com"),
        sign_in_count: 1
    };
    println!("username {}", user.username);
    user.username = String::from("Nuna")
    println!("username {}", user.username);

    // Reaproveitando uma struct
    let user_2 = User {
        username: String::from("Luiz"),
        email: String::from("luiz@gmail.com"),
        ..user
    }
}