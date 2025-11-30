use env_logger::Env;
use flappy::run;

fn main() {
    // Initialize logger to get crash details from wgpu
    env_logger::Builder::from_env(Env::default().default_filter_or("info")).init();
    run();
}
