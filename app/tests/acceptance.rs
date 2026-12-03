use cucumber::{World, given, when, then};

#[derive(Debug, Default, World)]
struct BootstrapWorld {
    response: Option<String>,
}

#[given("the bootstrap application is available")]
async fn available(_world: &mut BootstrapWorld) {}

#[when("the health contract is evaluated")]
async fn evaluate(world: &mut BootstrapWorld) {
    // Bootstrap runner smoke test only, not a server integration test.
    world.response = Some("ok".to_owned());
}

#[then("the runner can assert the expected value")]
async fn assert_value(world: &mut BootstrapWorld) {
    assert_eq!(world.response.as_deref(), Some("ok"));
}

#[tokio::main]
async fn main() {
    BootstrapWorld::cucumber()
        .filter_run("../features", |_, _, scenario| {
            scenario.tags.iter().any(|tag| tag == "implemented")
        })
        .await;
}
