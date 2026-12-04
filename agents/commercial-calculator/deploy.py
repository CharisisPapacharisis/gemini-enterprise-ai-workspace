import os
from importlib.metadata import version

import vertexai
from dotenv import load_dotenv
from vertexai import agent_engines

load_dotenv()

from commercial_calculator.agent import root_agent


def main():
    project_id = os.environ["GOOGLE_CLOUD_PROJECT"]
    location = os.environ["GOOGLE_CLOUD_LOCATION"]
    staging_bucket = os.environ["STAGING_BUCKET"]
    service_account = os.environ["RUNTIME_SERVICE_ACCOUNT"]

    client = vertexai.Client(
        project=project_id,
        location=location,
    )

    app = agent_engines.AdkApp(
        agent=root_agent,
    )

    requirements = [
        (
            "google-cloud-aiplatform[agent_engines,adk]"
            f"=={version('google-cloud-aiplatform')}"
        ),
        f"google-adk=={version('google-adk')}",
        f"python-dotenv=={version('python-dotenv')}",
        f"cloudpickle=={version('cloudpickle')}",
    ]

    remote_agent = client.agent_engines.create(
        agent=app,
        config={
            "display_name": "NRG Commercial Calculator",
            "description": (
                "Deterministic commercial profitability "
                "and approval requirement calculations."
            ),
            "requirements": requirements,
            "extra_packages": ["./commercial_calculator"],
            "staging_bucket": staging_bucket,
            "service_account": service_account,
            "min_instances": 0,
            "max_instances": 1,
        },
    )

    print("\nDeployment successful.")
    print("Agent Runtime resource name:")
    print(remote_agent.api_resource.name)


if __name__ == "__main__":
    main()