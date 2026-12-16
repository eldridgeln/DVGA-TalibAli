import os

# SQLAlchemy
SQLALCHEMY_FILE = f"{os.getcwd()}/dvga.db"
SQLALCHEMY_DATABASE_URI = f"sqlite:///{SQLALCHEMY_FILE}"
SQLALCHEMY_TRACK_MODIFICATIONS = False

# Flask
WEB_HOST  = os.environ.get('WEB_HOST', '127.0.0.1')
WEB_PORT  = os.environ.get('WEB_PORT', 5013)
WEB_DEBUG = os.environ.get('WEB_DEBUG', True)
WEB_UPLOADDIR = 'pastes/'

# Actionable Secret: Hardcoded production JWT/Flask signing secret
SECRET_KEY = "dvga_jwt_prod_7c9e2a4f8b1d6e3a9c5f2b8d4a7e1c6f"

# Realistic False Positive: Local developer fallback / test key (to be suppressed via allow-rule)
LOCAL_DEV_MOCK_TOKEN = "dvga_local_dev_mock_token_do_not_use_in_prod"

# GraphQL Security Protection
MAX_DEPTH = 8
MAX_COST = 10
