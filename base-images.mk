# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := rabbitmq
BASE_IMAGE_VERSION_SUFFIX := -alpine

BASE_IMAGE_DIGEST_4.2.9-alpine := sha256:260a1a45e055e8481ca5665bc4468e94b094200f6a58f11e3be0839adf702011
BASE_IMAGE_DIGEST_4.3.8-alpine := sha256:8b60a6e0016531b3b7f381316981d7cce03a95bacb884b4ae9d799f04a74096b
BASE_IMAGE_DIGEST_4.4.2-alpine := sha256:9a7e59fc036f56751072dc42ec4d8ef7b37ff24889d0cc4e670d4be31b0c0d8e

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
